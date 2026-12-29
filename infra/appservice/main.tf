locals {
  tags = {
    project    = "azure-playground"
    managed_by = "terraform-appservice"
    env        = var.env
  }
}

# Created by bootstrap. Read, not managed: destroying v1 must leave the RG and its state account alone.
data "azurerm_resource_group" "env" {
  name = "adp-${var.env}-rg"
}

# App names are global: they become <name>.azurewebsites.net.
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# The plan is the compute you pay for; apps run on it.
resource "azurerm_service_plan" "api" {
  name                = "adp-${var.env}-plan"
  resource_group_name = data.azurerm_resource_group.env.name
  location            = data.azurerm_resource_group.env.location
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = local.tags
}

resource "azurerm_linux_web_app" "api" {
  name                = "adp-${var.env}-api-${random_string.suffix.result}"
  resource_group_name = data.azurerm_resource_group.env.name
  location            = data.azurerm_resource_group.env.location
  service_plan_id     = azurerm_service_plan.api.id
  https_only          = true
  tags                = local.tags

  # No publish profiles: deploys must use Entra ID.
  ftp_publish_basic_authentication_enabled       = false
  webdeploy_publish_basic_authentication_enabled = false

  site_config {
    # Keeps the app loaded when idle. Not offered on the free tier, where the first request is slow.
    always_on  = var.sku_name != "F1"
    ftps_state = "Disabled"

    # Expects main.py at the root of the deployed zip. 8000 is App Service's default Python port.
    app_command_line = "python -m uvicorn main:app --host 0.0.0.0 --port 8000"

    application_stack {
      python_version = "3.12"
    }
  }
}

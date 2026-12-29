# Values each target's backend needs, via -backend-config.
output "state_backends" {
  description = "Per-env backend settings for infra/<target>."
  value = {
    for env in var.environments : env => {
      # Fed to each target's `terraform init -backend-config=...`. Names, not credentials:
      # shared keys are off, so reading state still needs a blob data role.
      resource_group_name  = azurerm_resource_group.env[env].name
      storage_account_name = azurerm_storage_account.tfstate[env].name
      container_name       = azurerm_storage_container.tfstate[env].name
    }
  }
}

data "azurerm_client_config" "current" {}

# Values for each GitHub environment's variables, used by azure/login and Terraform.
# Identifiers, not credentials: only a job in the matching GitHub environment can use them.
output "github_environment_variables" {
  description = "Per-env variables to set on the matching GitHub environment."
  value = {
    for env in var.environments : env => {
      AZURE_CLIENT_ID       = azuread_application.deploy[env].client_id
      AZURE_TENANT_ID       = data.azuread_client_config.current.tenant_id
      AZURE_SUBSCRIPTION_ID = data.azurerm_client_config.current.subscription_id
    }
  }
}

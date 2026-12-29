# Subscription comes from ARM_SUBSCRIPTION_ID; credentials from `az login`.
provider "azurerm" {
  features {}

  # Shared keys are disabled on the state accounts, so data-plane calls must use Entra ID.
  storage_use_azuread = true

  # The 4.x default ("legacy") silently registers dozens of namespaces, Microsoft.Web included.
  # "core" covers what bootstrap itself uses; what targets need is explicit in main.tf.
  resource_provider_registrations = "core"
}

# Entra ID is per tenant, not per subscription: tenant and credentials come from `az login`.
provider "azuread" {}

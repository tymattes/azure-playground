# Subscription comes from ARM_SUBSCRIPTION_ID; credentials from `az login` or, in the pipeline, OIDC.
provider "azurerm" {
  features {}

  # The deploy identity is Contributor on one RG and can't register providers; bootstrap does it.
  resource_provider_registrations = "none"
}

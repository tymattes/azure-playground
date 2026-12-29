terraform {
  required_version = "~> 1.9"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # Partial config: the env's RG, account and container come from -backend-config,
  # because backend blocks can't use variables.
  backend "azurerm" {
    key              = "appservice.tfstate"
    use_azuread_auth = true # shared keys are disabled on the state accounts
  }
}

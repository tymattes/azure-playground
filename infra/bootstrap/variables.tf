# This file contains variables for the bootstrap module. The bootstrap module creates the resource groups and storage accounts for each environment, as well as the Entra ID identities that will be used to access those resources.
variable "environments" {
  description = "Environments that get their own resource group and state storage."
  type        = set(string)
  default     = ["dev", "staging", "prod"]
}

# The Azure region for all bootstrap resources. The region is used for the RGs and storage accounts, but not for Entra ID identities, which are global.
variable "location" {
  description = "Azure region for all bootstrap resources."
  type        = string
  default     = "eastus"
}

# Pinned in each federated credential's subject alongside `environment:<env>`; the GitHub
# environment's protection rules (branch policy, prod approval) are what gate access.
# Repos created after 2026-07-15 get immutable subjects: names plus numeric owner/repo IDs, so
# someone who re-registers a deleted name can't inherit this trust. The match is exact. Look it up:
#   gh api repos/<owner>/<repo>/actions/oidc/customization/sub --jq .sub_claim_prefix
variable "github_subject_prefix" {
  description = "Repo part of the GitHub OIDC subject whose environments may federate into each env's identity."
  type        = string
  default     = "repo:tymattes@8504692/azure-playground@1428880695"
}

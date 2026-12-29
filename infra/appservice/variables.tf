variable "env" {
  description = "Environment to deploy: dev, staging or prod."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "env must be dev, staging or prod."
  }
}

variable "sku_name" {
  description = "App Service plan SKU, e.g. F1 (free) or B1."
  type        = string
}

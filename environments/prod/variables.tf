variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "eastus2"
}

variable "allowed_locations" {
  description = "Allowed Azure regions enforced via Azure Policy"
  type        = list(string)
  default     = ["eastus2", "westus2"]
}

variable "ops_alert_email" {
  description = "Email receiver for Monitor Action Group"
  type        = string
  default     = "devops-prod-alerts@corp.internal"
}

variable "common_tags" {
  description = "Common baseline tags applied to resources"
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Map of resource groups to deploy"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "key_vault_sku" {
  description = "Key Vault SKU tier"
  type        = string
  default     = "premium"
}

variable "backup_retention_days" {
  description = "Daily VM backup retention period in days"
  type        = number
  default     = 30
}

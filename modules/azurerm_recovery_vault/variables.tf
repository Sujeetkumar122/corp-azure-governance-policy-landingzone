variable "recovery_vaults" {
  description = "Map of Recovery Services Vaults to deploy"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku                 = optional(string, "Standard")
    soft_delete_enabled = optional(bool, true)
    storage_mode_type   = optional(string, "GeoRedundant")
    tags                = optional(map(string), {})
  }))
}

variable "backup_policies" {
  description = "Map of VM Backup Policies"
  type = map(object({
    name           = string
    vault_key      = string
    timezone       = optional(string, "UTC")
    backup_time    = optional(string, "23:00")
    retention_days = optional(number, 30)
  }))
  default = {}
}

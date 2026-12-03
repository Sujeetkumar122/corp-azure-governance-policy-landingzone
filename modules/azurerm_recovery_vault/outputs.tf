output "recovery_vault_ids" {
  description = "Map of Recovery Services Vault IDs"
  value       = { for k, v in azurerm_recovery_services_vault.vault : k => v.id }
}

output "backup_policy_ids" {
  description = "Map of VM Backup Policy IDs"
  value       = { for k, v in azurerm_backup_policy_vm.policy : k => v.id }
}

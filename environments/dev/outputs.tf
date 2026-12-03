output "policy_assignment_ids" {
  description = "IDs of applied Azure Policy assignments"
  value       = module.azure_policy.policy_assignment_ids
}

output "workspace_ids" {
  description = "IDs of Log Analytics Workspaces"
  value       = module.monitoring.workspace_ids
}

output "recovery_vault_ids" {
  description = "IDs of Recovery Services Vaults"
  value       = module.recovery_vault.recovery_vault_ids
}

output "key_vault_uri" {
  description = "URI of Governance Key Vault"
  value       = module.key_vault.key_vault_uris["gov-kv"]
}

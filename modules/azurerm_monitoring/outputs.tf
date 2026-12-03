output "workspace_ids" {
  description = "Map of Log Analytics Workspace IDs"
  value       = { for k, v in azurerm_log_analytics_workspace.law : k => v.id }
}

output "action_group_ids" {
  description = "Map of Action Group IDs"
  value       = { for k, v in azurerm_monitor_action_group.ag : k => v.id }
}

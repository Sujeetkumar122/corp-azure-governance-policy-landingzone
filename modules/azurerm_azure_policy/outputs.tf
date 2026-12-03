output "policy_assignment_ids" {
  description = "IDs of Azure Policy assignments"
  value       = { for k, v in azurerm_subscription_policy_assignment.assignment : k => v.id }
}

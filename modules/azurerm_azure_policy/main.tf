resource "azurerm_subscription_policy_assignment" "assignment" {
  for_each = var.policy_assignments

  name                 = each.value.name
  display_name         = each.value.display_name
  subscription_id      = each.value.subscription_id
  policy_definition_id = each.value.policy_definition_id
  location             = each.value.location
  parameters           = each.value.parameters_json
}

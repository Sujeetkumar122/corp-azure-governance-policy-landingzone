resource "azurerm_log_analytics_workspace" "law" {
  for_each = var.workspaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = each.value.retention_in_days
  tags                = each.value.tags
}

resource "azurerm_monitor_action_group" "ag" {
  for_each = var.action_groups

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  short_name          = each.value.short_name

  email_receiver {
    name          = each.value.email_receiver_name
    email_address = each.value.email_address
  }

  tags = each.value.tags
}

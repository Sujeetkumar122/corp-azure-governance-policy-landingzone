resource "azurerm_recovery_services_vault" "vault" {
  for_each = var.recovery_vaults

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku
  soft_delete_enabled = each.value.soft_delete_enabled
  storage_mode_type   = each.value.storage_mode_type
  tags                = each.value.tags
}

resource "azurerm_backup_policy_vm" "policy" {
  for_each = var.backup_policies

  name                = each.value.name
  resource_group_name = azurerm_recovery_services_vault.vault[each.value.vault_key].resource_group_name
  recovery_vault_name = azurerm_recovery_services_vault.vault[each.value.vault_key].name
  timezone            = each.value.timezone

  backup {
    frequency = "Daily"
    time      = each.value.backup_time
  }

  retention_daily {
    count = each.value.retention_days
  }
}

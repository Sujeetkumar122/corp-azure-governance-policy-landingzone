# ==============================================================================
# Azure Governance, Policy & Backup Landing Zone Orchestration - Development
# ==============================================================================

module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "azure_policy" {
  source = "../../modules/azurerm_azure_policy"
  policy_assignments = {
    "allowed-locations" = {
      name                 = "pol-${var.environment}-allowed-locs"
      display_name         = "Enforce Corporate Allowed Locations (${var.environment})"
      subscription_id      = data.azurerm_subscription.current.id
      policy_definition_id = data.azurerm_policy_definition.allowed_locations.id
      location             = var.location
      parameters_json = jsonencode({
        listOfAllowedLocations = {
          value = var.allowed_locations
        }
      })
    }
    "require-env-tag" = {
      name                 = "pol-${var.environment}-require-tag"
      display_name         = "Enforce Environment Tag on Resource Groups (${var.environment})"
      subscription_id      = data.azurerm_subscription.current.id
      policy_definition_id = data.azurerm_policy_definition.require_tag_rg.id
      location             = var.location
      parameters_json = jsonencode({
        tagName = {
          value = "Environment"
        }
      })
    }
  }
}

module "monitoring" {
  source = "../../modules/azurerm_monitoring"
  workspaces = {
    "central-law" = {
      name                = "log-${var.environment}-corp-gov-01"
      location            = var.location
      resource_group_name = module.resource_groups.resource_group_names["ops"]
      retention_in_days   = 30
      tags                = var.common_tags
    }
  }
  action_groups = {
    "ops-email" = {
      name                = "ag-${var.environment}-corp-ops-01"
      resource_group_name = module.resource_groups.resource_group_names["ops"]
      short_name          = "CorpOps"
      email_receiver_name = "DevSecOpsTeam"
      email_address       = var.ops_alert_email
      tags                = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

module "recovery_vault" {
  source = "../../modules/azurerm_recovery_vault"
  recovery_vaults = {
    "dr-vault" = {
      name                = "rsv-${var.environment}-corp-dr-01"
      location            = var.location
      resource_group_name = module.resource_groups.resource_group_names["backup"]
      sku                 = "Standard"
      soft_delete_enabled = true
      storage_mode_type   = "LocallyRedundant"
      tags                = var.common_tags
    }
  }
  backup_policies = {
    "daily-vm" = {
      name           = "pol-${var.environment}-vm-daily"
      vault_key      = "dr-vault"
      timezone       = "UTC"
      backup_time    = "23:00"
      retention_days = var.backup_retention_days
    }
  }
  depends_on = [module.resource_groups]
}

module "key_vault" {
  source = "../../modules/azurerm_key_vault"
  key_vaults = {
    "gov-kv" = {
      name                       = "kv-${var.environment}-govsec-01"
      location                   = var.location
      resource_group_name        = module.resource_groups.resource_group_names["security"]
      tenant_id                  = data.azurerm_client_config.current.tenant_id
      sku_name                   = var.key_vault_sku
      soft_delete_retention_days = 7
      purge_protection_enabled   = false
      tags                       = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

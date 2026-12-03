data "azurerm_client_config" "current" {}

data "azurerm_subscription" "current" {}

data "azurerm_policy_definition" "allowed_locations" {
  display_name = "Allowed locations"
}

data "azurerm_policy_definition" "require_tag_rg" {
  display_name = "Require a tag on resource groups"
}

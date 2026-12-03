environment           = "dev"
location              = "eastus2"
allowed_locations     = ["eastus2", "centralus"]
ops_alert_email       = "devops-dev-alerts@corp.internal"
key_vault_sku         = "standard"
backup_retention_days = 14

common_tags = {
  Environment = "dev"
  Project     = "Azure-Governance-Policy-DR"
  ManagedBy   = "Terraform"
  Compliance  = "CAF-Governance-Baseline"
}

resource_groups = {
  "ops" = {
    name     = "rg-dev-corp-gov-ops-eastus2-01"
    location = "eastus2"
  }
  "backup" = {
    name     = "rg-dev-corp-gov-bkp-eastus2-01"
    location = "eastus2"
  }
  "security" = {
    name     = "rg-dev-corp-gov-sec-eastus2-01"
    location = "eastus2"
  }
}

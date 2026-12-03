environment           = "prod"
location              = "eastus2"
allowed_locations     = ["eastus2", "westus2"]
ops_alert_email       = "devops-prod-alerts@corp.internal"
key_vault_sku         = "premium"
backup_retention_days = 30

common_tags = {
  Environment = "prod"
  Project     = "Azure-Governance-Policy-DR"
  ManagedBy   = "Terraform"
  Compliance  = "CAF-Governance-Baseline"
  SLA         = "99.99-DR-Ready"
}

resource_groups = {
  "ops" = {
    name     = "rg-prod-corp-gov-ops-eastus2-01"
    location = "eastus2"
  }
  "backup" = {
    name     = "rg-prod-corp-gov-bkp-eastus2-01"
    location = "eastus2"
  }
  "security" = {
    name     = "rg-prod-corp-gov-sec-eastus2-01"
    location = "eastus2"
  }
}

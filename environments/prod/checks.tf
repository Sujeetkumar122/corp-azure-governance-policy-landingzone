check "environment_name_validation" {
  assert {
    condition     = var.environment == "prod"
    error_message = "Production configuration must set 'environment' strictly to 'prod'."
  }
}

check "backup_retention_minimum" {
  assert {
    condition     = var.backup_retention_days >= 30
    error_message = "Production VM backup retention must be at least 30 days for RPO compliance."
  }
}

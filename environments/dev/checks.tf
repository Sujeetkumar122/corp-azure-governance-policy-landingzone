check "environment_name_validation" {
  assert {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Variable 'environment' must be one of: 'dev', 'stage', or 'prod'."
  }
}

check "backup_retention_minimum" {
  assert {
    condition     = var.backup_retention_days >= 7
    error_message = "VM backup retention must be at least 7 days."
  }
}

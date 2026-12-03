# Corporate Azure Governance, Policy & Backup Landing Zone

## Overview
Enterprise-grade modular Terraform framework enforcing **Azure Policy-as-Code governance**, **Azure Monitor Action Groups & Activity Log Alerting**, **Log Analytics telemetry**, **Azure Recovery Services Vault Backup Policies (DR/RPO)**, and **Key Vault compliance** aligned with the Microsoft Cloud Adoption Framework (CAF).

---

## Architecture Topology
```text
+----------------------------------------------------------------------------------------------------+
|                               AZURE SUBSCRIPTION GOVERNANCE & COMPLIANCE                           |
|                                                                                                    |
|  [ Azure Policy-as-Code ]           [ Monitoring & Alerting ]          [ Backup & Disaster Rec. ]  |
|   • Allowed Locations Guardrail      • Log Analytics Workspace          • Recovery Services Vault  |
|   • Mandatory Tagging Enforcement    • Action Group & Ops Alerts        • Daily VM Backup Policy   |
+----------------------------------------------------------------------------------------------------+
```

---

## Repository Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-governance-policy-landingzone/
├── .gitignore
├── .tflint.hcl                        # Enterprise TFLint Azure ruleset
├── README.md                          # Architecture & operational runbook
├── environments/
│   ├── dev/                           # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
│   └── prod/                          # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_azure_policy/
    ├── azurerm_monitoring/
    ├── azurerm_recovery_vault/
    └── azurerm_key_vault/
```

---

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```

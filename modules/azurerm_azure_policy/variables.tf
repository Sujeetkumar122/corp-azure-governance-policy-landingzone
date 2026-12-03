variable "policy_assignments" {
  description = "Map of subscription-level Azure Policy assignments"
  type = map(object({
    name                 = string
    display_name         = string
    subscription_id      = string
    policy_definition_id = string
    location             = optional(string, "eastus2")
    parameters_json      = optional(string)
  }))
}

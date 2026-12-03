variable "workspaces" {
  description = "Map of Log Analytics Workspaces"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    retention_in_days   = optional(number, 30)
    tags                = optional(map(string), {})
  }))
}

variable "action_groups" {
  description = "Map of Monitor Action Groups"
  type = map(object({
    name                = string
    resource_group_name = string
    short_name          = string
    email_receiver_name = string
    email_address       = string
    tags                = optional(map(string), {})
  }))
  default = {}
}

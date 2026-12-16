variable "machine_learning_workspace_network_outbound_rule_fqdns" {
  description = <<EOT
Map of machine_learning_workspace_network_outbound_rule_fqdns, attributes below
Required:
    - destination_fqdn
    - name
    - workspace_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    destination_fqdn = string
    name             = string
    workspace_id     = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_fqdns : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_fqdns : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.machine_learning_workspace_network_outbound_rule_fqdns : (
        length(v.destination_fqdn) > 0
      )
    ])
    error_message = "must not be empty"
  }
}


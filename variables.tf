variable "cost_anomaly_alerts" {
  description = <<EOT
Map of cost_anomaly_alerts, attributes below
Required:
    - display_name
    - email_addresses
    - email_subject
    - name
Optional:
    - message
    - notification_email
    - subscription_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    display_name       = string
    email_addresses    = set(string)
    email_subject      = string
    name               = string
    message            = optional(string)
    notification_email = optional(string)
    subscription_id    = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        can(regex("^([a-z\\d-]*)$", v.name))
      )
    ])
    error_message = "must contain only lowercase letters, numbers and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        length(v.display_name) >= 1 && length(v.display_name) <= 25
      )
    ])
    error_message = "must be between 1 and 25 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        v.notification_email == null || (length(v.notification_email) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        length(v.email_subject) >= 1 && length(v.email_subject) <= 50
      )
    ])
    error_message = "must be between 1 and 50 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        alltrue([for x in v.email_addresses : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cost_anomaly_alerts : (
        v.message == null || (length(v.message) >= 1 && length(v.message) <= 250)
      )
    ])
    error_message = "must be between 1 and 250 characters"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


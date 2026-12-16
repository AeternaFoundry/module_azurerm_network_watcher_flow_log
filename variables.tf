variable "network_watcher_flow_logs" {
  description = <<EOT
Map of network_watcher_flow_logs, attributes below
Required:
    - enabled
    - name
    - network_watcher_name
    - resource_group_name
    - storage_account_id
    - target_resource_id
    - retention_policy (block):
        - days (required)
        - enabled (required)
Optional:
    - location
    - tags
    - version
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
    - traffic_analytics (block):
        - enabled (required)
        - interval_in_minutes (optional)
        - workspace_id (required)
        - workspace_region (required)
        - workspace_resource_id (required)
EOT

  type = map(object({
    enabled              = bool
    name                 = string
    network_watcher_name = string
    resource_group_name  = string
    storage_account_id   = string
    target_resource_id   = string
    location             = optional(string)
    tags                 = optional(map(string))
    version              = optional(number)
    retention_policy = object({
      days    = number
      enabled = bool
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
    traffic_analytics = optional(object({
      enabled               = bool
      interval_in_minutes   = optional(number)
      workspace_id          = string
      workspace_region      = string
      workspace_resource_id = string
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        can(regex("^[^\\W_]$|^[^\\W_][\\w.\\-]{0,78}[\\w]$", v.name))
      )
    ])
    error_message = "the name can be up to 80 characters long. It must begin with a word character, and it must end with a word character or with '_'. The name may contain word characters or '.', '-', '_'"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id))) || (can(regex("^(/[^/]+/[^/]+)+$", v.target_resource_id)))
      )
    ])
    error_message = "any of: must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID; must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        v.traffic_analytics == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.traffic_analytics.workspace_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        v.traffic_analytics == null || (v.traffic_analytics.interval_in_minutes == null || (contains([10, 60], v.traffic_analytics.interval_in_minutes)))
      )
    ])
    error_message = "must be one of: 10, 60"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        v.version == null || (v.version >= 1 && v.version <= 2)
      )
    ])
    error_message = "must be between 1 and 2"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        v.location == null || (length(trimspace(v.location)) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_watcher_flow_logs : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


resource "azurerm_network_watcher_flow_log" "network_watcher_flow_logs" {
  for_each = var.network_watcher_flow_logs

  enabled              = each.value.enabled
  name                 = each.value.name
  network_watcher_name = each.value.network_watcher_name
  resource_group_name  = each.value.resource_group_name
  storage_account_id   = each.value.storage_account_id
  target_resource_id   = each.value.target_resource_id
  location             = each.value.location
  tags                 = each.value.tags
  version              = each.value.version

  retention_policy {
    days    = each.value.retention_policy.days
    enabled = each.value.retention_policy.enabled
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }

  dynamic "traffic_analytics" {
    for_each = each.value.traffic_analytics != null ? [each.value.traffic_analytics] : []
    content {
      enabled               = traffic_analytics.value.enabled
      interval_in_minutes   = traffic_analytics.value.interval_in_minutes
      workspace_id          = traffic_analytics.value.workspace_id
      workspace_region      = traffic_analytics.value.workspace_region
      workspace_resource_id = traffic_analytics.value.workspace_resource_id
    }
  }
}


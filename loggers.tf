resource "azurerm_api_management_logger" "this" {
  for_each = { for l in var.loggers : l.name => l }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  resource_id         = each.value.resource_id
  buffered            = each.value.buffered
  description         = each.value.description

  dynamic "application_insights" {
    for_each = each.value.application_insights != null ? [each.value.application_insights] : []
    content {
      instrumentation_key = application_insights.value.instrumentation_key
    }
  }

  dynamic "eventhub" {
    for_each = each.value.eventhub != null ? [each.value.eventhub] : []
    content {
      name                             = eventhub.value.name
      connection_string                = eventhub.value.connection_string
      endpoint_uri                     = eventhub.value.endpoint_uri
      user_assigned_identity_client_id = eventhub.value.user_assigned_identity_client_id
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_logger"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_logger"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_logger"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_logger"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

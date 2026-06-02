resource "azurerm_api_management_diagnostic" "this" {
  for_each = { for d in var.diagnostics : d.identifier => d }

  identifier                = each.value.identifier
  resource_group_name       = data.azurerm_resource_group.this.name
  api_management_name       = azurerm_api_management.this.name
  api_management_logger_id  = each.value.api_management_logger_id
  sampling_percentage       = each.value.sampling_percentage
  always_log_errors         = each.value.always_log_errors
  log_client_ip             = each.value.log_client_ip
  verbosity                 = each.value.verbosity
  http_correlation_protocol = each.value.http_correlation_protocol
  operation_name_format     = each.value.operation_name_format

  dynamic "frontend_request" {
    for_each = each.value.frontend_request != null ? [each.value.frontend_request] : []
    content {
      body_bytes     = frontend_request.value.body_bytes
      headers_to_log = frontend_request.value.headers_to_log
    }
  }

  dynamic "frontend_response" {
    for_each = each.value.frontend_response != null ? [each.value.frontend_response] : []
    content {
      body_bytes     = frontend_response.value.body_bytes
      headers_to_log = frontend_response.value.headers_to_log
    }
  }

  dynamic "backend_request" {
    for_each = each.value.backend_request != null ? [each.value.backend_request] : []
    content {
      body_bytes     = backend_request.value.body_bytes
      headers_to_log = backend_request.value.headers_to_log
    }
  }

  dynamic "backend_response" {
    for_each = each.value.backend_response != null ? [each.value.backend_response] : []
    content {
      body_bytes     = backend_response.value.body_bytes
      headers_to_log = backend_response.value.headers_to_log
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_diagnostic"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_diagnostic"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_diagnostic"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_diagnostic"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

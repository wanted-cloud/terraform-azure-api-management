resource "azurerm_api_management_openid_connect_provider" "this" {
  for_each = { for p in var.openid_connect_providers : p.name => p }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  display_name        = each.value.display_name
  client_id           = each.value.client_id
  client_secret       = each.value.client_secret
  metadata_endpoint   = each.value.metadata_endpoint
  description         = each.value.description

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_openid_connect_provider"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_openid_connect_provider"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_openid_connect_provider"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_openid_connect_provider"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

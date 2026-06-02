resource "azurerm_api_management_group" "this" {
  for_each = { for g in var.groups : g.name => g }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  display_name        = each.value.display_name
  description         = each.value.description
  external_id         = each.value.external_id
  type                = each.value.type

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_group"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_group"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_group"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_group"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

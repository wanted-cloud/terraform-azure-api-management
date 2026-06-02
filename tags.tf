resource "azurerm_api_management_tag" "this" {
  for_each = { for t in var.api_tags : t.name => t }

  api_management_id = azurerm_api_management.this.id
  name              = each.value.name
  display_name      = each.value.display_name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_tag"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_tag"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_tag"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_tag"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

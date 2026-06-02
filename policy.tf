resource "azurerm_api_management_policy" "this" {
  count = var.policy != null ? 1 : 0

  api_management_id = azurerm_api_management.this.id
  xml_content       = try(var.policy.xml_content, null)
  xml_link          = try(var.policy.xml_link, null)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_policy"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_policy"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_policy"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_policy"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

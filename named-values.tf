resource "azurerm_api_management_named_value" "this" {
  for_each = { for nv in var.named_values : nv.name => nv }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  display_name        = each.value.display_name
  value               = each.value.value
  secret              = each.value.secret
  tags                = each.value.tags

  dynamic "value_from_key_vault" {
    for_each = each.value.value_from_key_vault != null ? [each.value.value_from_key_vault] : []
    content {
      secret_id          = value_from_key_vault.value.secret_id
      identity_client_id = value_from_key_vault.value.identity_client_id
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_named_value"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_named_value"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_named_value"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_named_value"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

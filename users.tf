resource "azurerm_api_management_user" "this" {
  for_each = { for u in var.users : u.user_id => u }

  user_id             = each.value.user_id
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  first_name          = each.value.first_name
  last_name           = each.value.last_name
  email               = each.value.email
  state               = each.value.state
  note                = each.value.note
  password            = each.value.password
  confirmation        = each.value.confirmation

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_user"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_user"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_user"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_user"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

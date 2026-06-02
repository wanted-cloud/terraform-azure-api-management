resource "azurerm_api_management_certificate" "this" {
  for_each = { for c in var.certificates : c.name => c }

  name                         = each.value.name
  resource_group_name          = data.azurerm_resource_group.this.name
  api_management_name          = azurerm_api_management.this.name
  data                         = each.value.data
  password                     = each.value.password
  key_vault_secret_id          = each.value.key_vault_secret_id
  key_vault_identity_client_id = each.value.key_vault_identity_client_id

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_certificate"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_certificate"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_certificate"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_certificate"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_subscription" "this" {
  for_each = { for s in var.subscriptions : s.subscription_id => s }

  api_management_name = azurerm_api_management.this.name
  resource_group_name = data.azurerm_resource_group.this.name
  display_name        = each.value.display_name
  subscription_id     = each.value.subscription_id
  user_id             = each.value.user_id != null ? try(azurerm_api_management_user.this[each.value.user_id].id, each.value.user_id) : null
  product_id          = each.value.product_id != null ? try(azurerm_api_management_product.this[each.value.product_id].id, each.value.product_id) : null
  api_id              = each.value.api_id
  state               = each.value.state
  primary_key         = each.value.primary_key
  secondary_key       = each.value.secondary_key
  allow_tracing       = each.value.allow_tracing

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_subscription"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_subscription"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_subscription"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_subscription"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

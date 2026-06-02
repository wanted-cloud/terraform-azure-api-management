resource "azurerm_api_management_redis_cache" "this" {
  for_each = { for c in var.redis_caches : c.name => c }

  name              = each.value.name
  api_management_id = azurerm_api_management.this.id
  connection_string = each.value.connection_string
  cache_location    = each.value.cache_location
  redis_cache_id    = each.value.redis_cache_id
  description       = each.value.description

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_redis_cache"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_redis_cache"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_redis_cache"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_redis_cache"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

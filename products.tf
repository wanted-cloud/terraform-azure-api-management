resource "azurerm_api_management_product" "this" {
  for_each = { for p in var.products : p.product_id => p }

  product_id            = each.value.product_id
  api_management_name   = azurerm_api_management.this.name
  resource_group_name   = data.azurerm_resource_group.this.name
  display_name          = each.value.display_name
  subscription_required = each.value.subscription_required
  published             = each.value.published
  approval_required     = each.value.approval_required
  description           = each.value.description
  terms                 = each.value.terms
  subscriptions_limit   = each.value.subscriptions_limit

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_product"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_product"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_product"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_product"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

# Flatten the products x groups cross-product so each link becomes a distinct resource instance.
resource "azurerm_api_management_product_group" "this" {
  for_each = {
    for pair in flatten([
      for p in var.products : [
        for g in coalesce(p.groups, []) : {
          product_id = p.product_id
          group_name = g
        }
      ]
    ]) : "${pair.product_id}/${pair.group_name}" => pair
  }

  product_id          = azurerm_api_management_product.this[each.value.product_id].product_id
  group_name          = try(azurerm_api_management_group.this[each.value.group_name].name, each.value.group_name)
  api_management_name = azurerm_api_management.this.name
  resource_group_name = data.azurerm_resource_group.this.name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_group"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_group"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_group"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_product_policy" "this" {
  for_each = {
    for p in var.products : p.product_id => p
    if p.policy != null
  }

  product_id          = azurerm_api_management_product.this[each.key].product_id
  api_management_name = azurerm_api_management.this.name
  resource_group_name = data.azurerm_resource_group.this.name
  xml_content         = try(each.value.policy.xml_content, null)
  xml_link            = try(each.value.policy.xml_link, null)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_policy"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_policy"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_policy"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_policy"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_product_tag" "this" {
  for_each = {
    for pair in flatten([
      for p in var.products : [
        for t in coalesce(p.tags, []) : {
          product_id = p.product_id
          tag_name   = t
        }
      ]
    ]) : "${pair.product_id}/${pair.tag_name}" => pair
  }

  api_management_product_id = azurerm_api_management_product.this[each.value.product_id].product_id
  name                      = try(azurerm_api_management_tag.this[each.value.tag_name].name, each.value.tag_name)
  api_management_name       = azurerm_api_management.this.name
  resource_group_name       = data.azurerm_resource_group.this.name

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_tag"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_tag"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_product_tag"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

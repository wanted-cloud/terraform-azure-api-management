resource "azurerm_api_management_notification_recipient_email" "this" {
  for_each = {
    for r in var.notification_recipient_emails : "${r.notification_type}/${r.email}" => r
  }

  api_management_id = azurerm_api_management.this.id
  notification_type = each.value.notification_type
  email             = each.value.email

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_email"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_email"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_email"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_notification_recipient_user" "this" {
  for_each = {
    for r in var.notification_recipient_users : "${r.notification_type}/${r.user_id}" => r
  }

  api_management_id = azurerm_api_management.this.id
  notification_type = each.value.notification_type
  user_id           = try(azurerm_api_management_user.this[each.value.user_id].user_id, each.value.user_id)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_user"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_user"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_notification_recipient_user"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

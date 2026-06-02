resource "azurerm_api_management_email_template" "this" {
  for_each = { for t in var.email_templates : t.template_name => t }

  template_name       = each.value.template_name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  subject             = each.value.subject
  body                = each.value.body

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_email_template"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_email_template"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_email_template"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_email_template"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

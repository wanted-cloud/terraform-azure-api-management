/*
 * # wanted-cloud/terraform-azure-api-management
 *
 * Terraform building block managing Azure API Management service and root-scope resources.
 */

resource "azurerm_api_management" "this" {
  name                = var.name
  location            = var.location != "" ? var.location : data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name
  publisher_name      = var.publisher_name
  publisher_email     = var.publisher_email
  sku_name            = var.sku_name

  public_network_access_enabled = var.public_network_access_enabled
  min_api_version               = var.min_api_version != "" ? var.min_api_version : null
  notification_sender_email     = var.notification_sender_email != "" ? var.notification_sender_email : null
  client_certificate_enabled    = var.client_certificate_enabled
  gateway_disabled              = var.gateway_disabled
  virtual_network_type          = var.virtual_network_type
  zones                         = length(var.zones) > 0 ? var.zones : null

  tags = merge(local.metadata.tags, var.tags)

  dynamic "identity" {
    for_each = var.identity_type != "" ? [var.identity_type] : []
    content {
      type         = identity.value
      identity_ids = var.user_assigned_identity_ids
    }
  }

  dynamic "virtual_network_configuration" {
    for_each = var.virtual_network_type != "None" && var.subnet_id != "" ? [1] : []
    content {
      subnet_id = var.subnet_id
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

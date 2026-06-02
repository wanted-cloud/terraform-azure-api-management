locals {
  custom_domains_present = var.custom_domains != null && (
    length(try(var.custom_domains.gateway, [])) > 0 ||
    length(try(var.custom_domains.developer_portal, [])) > 0 ||
    length(try(var.custom_domains.management, [])) > 0 ||
    length(try(var.custom_domains.portal, [])) > 0 ||
    length(try(var.custom_domains.scm, [])) > 0
  )
}

resource "azurerm_api_management_custom_domain" "this" {
  count = local.custom_domains_present ? 1 : 0

  api_management_id = azurerm_api_management.this.id

  dynamic "gateway" {
    for_each = try(var.custom_domains.gateway, [])
    content {
      host_name                       = gateway.value.host_name
      key_vault_certificate_id        = gateway.value.key_vault_certificate_id
      certificate                     = gateway.value.certificate
      certificate_password            = gateway.value.certificate_password
      negotiate_client_certificate    = gateway.value.negotiate_client_certificate
      default_ssl_binding             = gateway.value.default_ssl_binding
      ssl_keyvault_identity_client_id = gateway.value.ssl_keyvault_identity_client_id
    }
  }

  dynamic "developer_portal" {
    for_each = try(var.custom_domains.developer_portal, [])
    content {
      host_name                       = developer_portal.value.host_name
      key_vault_certificate_id        = developer_portal.value.key_vault_certificate_id
      certificate                     = developer_portal.value.certificate
      certificate_password            = developer_portal.value.certificate_password
      negotiate_client_certificate    = developer_portal.value.negotiate_client_certificate
      ssl_keyvault_identity_client_id = developer_portal.value.ssl_keyvault_identity_client_id
    }
  }

  dynamic "management" {
    for_each = try(var.custom_domains.management, [])
    content {
      host_name                       = management.value.host_name
      key_vault_certificate_id        = management.value.key_vault_certificate_id
      certificate                     = management.value.certificate
      certificate_password            = management.value.certificate_password
      negotiate_client_certificate    = management.value.negotiate_client_certificate
      ssl_keyvault_identity_client_id = management.value.ssl_keyvault_identity_client_id
    }
  }

  dynamic "portal" {
    for_each = try(var.custom_domains.portal, [])
    content {
      host_name                       = portal.value.host_name
      key_vault_certificate_id        = portal.value.key_vault_certificate_id
      certificate                     = portal.value.certificate
      certificate_password            = portal.value.certificate_password
      negotiate_client_certificate    = portal.value.negotiate_client_certificate
      ssl_keyvault_identity_client_id = portal.value.ssl_keyvault_identity_client_id
    }
  }

  dynamic "scm" {
    for_each = try(var.custom_domains.scm, [])
    content {
      host_name                       = scm.value.host_name
      key_vault_certificate_id        = scm.value.key_vault_certificate_id
      certificate                     = scm.value.certificate
      certificate_password            = scm.value.certificate_password
      negotiate_client_certificate    = scm.value.negotiate_client_certificate
      ssl_keyvault_identity_client_id = scm.value.ssl_keyvault_identity_client_id
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_custom_domain"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_custom_domain"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_custom_domain"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_custom_domain"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

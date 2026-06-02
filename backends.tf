resource "azurerm_api_management_backend" "this" {
  for_each = { for b in var.backends : b.name => b }

  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  protocol            = each.value.protocol
  url                 = each.value.url
  description         = each.value.description
  resource_id         = each.value.resource_id
  title               = each.value.title

  dynamic "credentials" {
    for_each = each.value.credentials != null ? [each.value.credentials] : []
    content {
      certificate = credentials.value.certificate
      header      = credentials.value.header
      query       = credentials.value.query

      dynamic "authorization" {
        for_each = credentials.value.authorization != null ? [credentials.value.authorization] : []
        content {
          scheme    = authorization.value.scheme
          parameter = authorization.value.parameter
        }
      }
    }
  }

  dynamic "proxy" {
    for_each = each.value.proxy != null ? [each.value.proxy] : []
    content {
      url      = proxy.value.url
      username = proxy.value.username
      password = proxy.value.password
    }
  }

  dynamic "tls" {
    for_each = each.value.tls != null ? [each.value.tls] : []
    content {
      validate_certificate_chain = tls.value.validate_certificate_chain
      validate_certificate_name  = tls.value.validate_certificate_name
    }
  }

  dynamic "service_fabric_cluster" {
    for_each = each.value.service_fabric_cluster != null ? [each.value.service_fabric_cluster] : []
    content {
      client_certificate_id            = service_fabric_cluster.value.client_certificate_id
      client_certificate_thumbprint    = service_fabric_cluster.value.client_certificate_thumbprint
      management_endpoints             = service_fabric_cluster.value.management_endpoints
      max_partition_resolution_retries = service_fabric_cluster.value.max_partition_resolution_retries
      server_certificate_thumbprints   = service_fabric_cluster.value.server_certificate_thumbprints

      dynamic "server_x509_name" {
        for_each = service_fabric_cluster.value.server_x509_name != null ? service_fabric_cluster.value.server_x509_name : []
        content {
          issuer_certificate_thumbprint = server_x509_name.value.issuer_certificate_thumbprint
          name                          = server_x509_name.value.name
        }
      }
    }
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_backend"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_backend"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_backend"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_backend"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

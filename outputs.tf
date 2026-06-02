output "id" {
  description = "Resource ID of the API Management service."
  value       = azurerm_api_management.this.id
}

output "name" {
  description = "Name of the API Management service."
  value       = azurerm_api_management.this.name
}

output "location" {
  description = "Azure region of the API Management service."
  value       = azurerm_api_management.this.location
}

output "resource_group_name" {
  description = "Resource group containing the API Management service."
  value       = azurerm_api_management.this.resource_group_name
}

output "gateway_url" {
  description = "Default gateway URL of the API Management service."
  value       = azurerm_api_management.this.gateway_url
}

output "management_api_url" {
  description = "Management API URL of the API Management service."
  value       = azurerm_api_management.this.management_api_url
}

output "scm_url" {
  description = "SCM endpoint URL of the API Management service."
  value       = azurerm_api_management.this.scm_url
}

output "developer_portal_url" {
  description = "Developer portal URL of the API Management service."
  value       = azurerm_api_management.this.developer_portal_url
}

output "identity" {
  description = "Managed identity block of the API Management service, when configured."
  value       = try(azurerm_api_management.this.identity, null)
}

output "public_ip_addresses" {
  description = "Public IP addresses assigned to the API Management service."
  value       = azurerm_api_management.this.public_ip_addresses
}

output "private_ip_addresses" {
  description = "Private IP addresses assigned to the API Management service when deployed into a virtual network."
  value       = azurerm_api_management.this.private_ip_addresses
}

output "api_management" {
  description = "Full API Management service resource for advanced consumers."
  value       = azurerm_api_management.this
}

output "backends" {
  description = "Map of managed backends keyed by name with id, url, and name."
  value = {
    for k, v in azurerm_api_management_backend.this : k => {
      id   = v.id
      url  = v.url
      name = v.name
    }
  }
}

output "products" {
  description = "Map of managed product resource IDs keyed by product_id."
  value       = { for k, v in azurerm_api_management_product.this : k => v.id }
}

output "groups" {
  description = "Map of managed group resource IDs keyed by name."
  value       = { for k, v in azurerm_api_management_group.this : k => v.id }
}

output "named_values" {
  description = "Map of managed named value resource IDs keyed by name."
  value       = { for k, v in azurerm_api_management_named_value.this : k => v.id }
}

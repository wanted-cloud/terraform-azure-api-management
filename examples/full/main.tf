module "template" {
  source = "../.."

  name                = "example-apim-full"
  resource_group_name = "example-rg"
  location            = "Germany West Central"
  sku_name            = "Developer_1"
  publisher_name      = "Example Org"
  publisher_email     = "platform@example.com"
  identity_type       = "SystemAssigned"
  tags                = { environment = "test", workload = "api" }

  named_values = [
    {
      name         = "log-level"
      display_name = "log-level"
      value        = "info"
    },
    {
      name         = "release-channel"
      display_name = "release-channel"
      value        = "stable"
      tags         = ["ops"]
    },
  ]

  certificates = [
    {
      name = "client-root-ca"
      data = "MIIDazCCAlOgAwIBAgIUExampleBase64=="
    },
  ]

  backends = [
    {
      name        = "primary-origin"
      protocol    = "http"
      url         = "https://origin.example.com"
      description = "Primary upstream backend"
      tls = {
        validate_certificate_chain = true
        validate_certificate_name  = true
      }
    },
  ]

  loggers = [
    {
      name        = "appinsights"
      description = "Application Insights logger"
      application_insights = {
        instrumentation_key = "00000000-0000-0000-0000-000000000000"
      }
    },
  ]

  groups = [
    {
      name         = "partners"
      display_name = "Partners"
      description  = "External partner group"
    },
  ]

  users = [
    {
      user_id    = "alice"
      first_name = "Alice"
      last_name  = "Example"
      email      = "alice@example.com"
    },
  ]

  api_tags = [
    { name = "public", display_name = "Public" },
    { name = "internal", display_name = "Internal" },
  ]

  products = [
    {
      product_id            = "starter"
      display_name          = "Starter"
      subscription_required = true
      published             = true
      approval_required     = false
      description           = "Starter tier product"
      groups                = ["partners"]
      tags                  = ["public"]
      policy = {
        xml_content = <<-XML
          <policies>
            <inbound>
              <base />
              <rate-limit calls="100" renewal-period="60" />
            </inbound>
            <backend><base /></backend>
            <outbound><base /></outbound>
            <on-error><base /></on-error>
          </policies>
        XML
      }
    },
  ]

  subscriptions = [
    {
      subscription_id = "alice-starter"
      display_name    = "Alice on Starter"
      user_id         = "alice"
      product_id      = "starter"
      state           = "active"
    },
  ]

  custom_domains = {
    gateway = [
      {
        host_name                = "api.example.com"
        key_vault_certificate_id = "https://example-kv.vault.azure.net/secrets/api-cert"
      },
    ]
  }

  identity_provider_aad = {
    client_id       = "00000000-0000-0000-0000-000000000000"
    client_secret   = "redacted-secret-value"
    allowed_tenants = ["00000000-0000-0000-0000-000000000000"]
  }
}

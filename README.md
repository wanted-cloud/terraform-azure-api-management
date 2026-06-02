<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-api-management

Terraform building block managing Azure API Management service and root-scope resources.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.60.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (>=4.60.0)

## Required Inputs

The following input variables are required:

### <a name="input_name"></a> [name](#input\_name)

Description: Name of the API Management service.

Type: `string`

### <a name="input_publisher_email"></a> [publisher\_email](#input\_publisher\_email)

Description: Publisher email used as the default sender address for notifications.

Type: `string`

### <a name="input_publisher_name"></a> [publisher\_name](#input\_publisher\_name)

Description: Publisher name visible in the developer portal and email notifications.

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group in which the API Management service will be created.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_api_tags"></a> [api\_tags](#input\_api\_tags)

Description: API Management tags (the APIM-scoped tag entity, distinct from Azure resource tags).

Type:

```hcl
list(object({
    name         = string
    display_name = optional(string)
  }))
```

Default: `[]`

### <a name="input_backends"></a> [backends](#input\_backends)

Description: Service-scoped backends used by APIs and policies.

Type:

```hcl
list(object({
    name        = string
    protocol    = string
    url         = string
    description = optional(string)
    resource_id = optional(string)
    title       = optional(string)
    credentials = optional(object({
      authorization = optional(object({
        scheme    = string
        parameter = string
      }))
      certificate = optional(list(string))
      header      = optional(map(string))
      query       = optional(map(string))
    }))
    proxy = optional(object({
      url      = string
      username = string
      password = string
    }))
    tls = optional(object({
      validate_certificate_chain = optional(bool)
      validate_certificate_name  = optional(bool)
    }))
    service_fabric_cluster = optional(object({
      client_certificate_id            = optional(string)
      client_certificate_thumbprint    = optional(string)
      management_endpoints             = list(string)
      max_partition_resolution_retries = number
      server_certificate_thumbprints   = optional(list(string))
      server_x509_name = optional(list(object({
        issuer_certificate_thumbprint = string
        name                          = string
      })))
    }))
  }))
```

Default: `[]`

### <a name="input_certificates"></a> [certificates](#input\_certificates)

Description: Service-scoped certificates available to APIM policies and backends.

Type:

```hcl
list(object({
    name                         = string
    data                         = optional(string)
    password                     = optional(string)
    key_vault_secret_id          = optional(string)
    key_vault_identity_client_id = optional(string)
  }))
```

Default: `[]`

### <a name="input_client_certificate_enabled"></a> [client\_certificate\_enabled](#input\_client\_certificate\_enabled)

Description: Whether client certificate authentication is enforced at the gateway. Only valid for Consumption SKU.

Type: `bool`

Default: `false`

### <a name="input_custom_domains"></a> [custom\_domains](#input\_custom\_domains)

Description: Custom domain configuration for the API Management endpoints. Each list entry binds a hostname (and optional certificate material) to the corresponding endpoint.

Type:

```hcl
object({
    gateway = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      default_ssl_binding             = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    developer_portal = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    management = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    portal = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    scm = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
  })
```

Default: `null`

### <a name="input_diagnostics"></a> [diagnostics](#input\_diagnostics)

Description: Service-level diagnostic identifiers (typically `applicationinsights` or `azuremonitor`). `api_management_logger_id` references a logger managed externally or by this module.

Type:

```hcl
list(object({
    identifier                = string
    api_management_logger_id  = string
    sampling_percentage       = optional(number)
    always_log_errors         = optional(bool)
    log_client_ip             = optional(bool)
    verbosity                 = optional(string)
    http_correlation_protocol = optional(string)
    operation_name_format     = optional(string)
    frontend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    frontend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    backend_request = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
    backend_response = optional(object({
      body_bytes     = optional(number)
      headers_to_log = optional(list(string))
    }))
  }))
```

Default: `[]`

### <a name="input_email_templates"></a> [email\_templates](#input\_email\_templates)

Description: Overridden API Management email templates.

Type:

```hcl
list(object({
    template_name = string
    subject       = string
    body          = string
  }))
```

Default: `[]`

### <a name="input_gateway_disabled"></a> [gateway\_disabled](#input\_gateway\_disabled)

Description: Whether the gateway is disabled in regions other than the primary. Only valid for multi-region deployments.

Type: `bool`

Default: `false`

### <a name="input_groups"></a> [groups](#input\_groups)

Description: API Management groups.

Type:

```hcl
list(object({
    name         = string
    display_name = string
    description  = optional(string)
    external_id  = optional(string)
    type         = optional(string)
  }))
```

Default: `[]`

### <a name="input_identity_provider_aad"></a> [identity\_provider\_aad](#input\_identity\_provider\_aad)

Description: Azure Active Directory identity provider configuration.

Type:

```hcl
object({
    client_id       = string
    client_secret   = string
    allowed_tenants = list(string)
    client_library  = optional(string)
    signin_tenant   = optional(string)
  })
```

Default: `null`

### <a name="input_identity_provider_aadb2c"></a> [identity\_provider\_aadb2c](#input\_identity\_provider\_aadb2c)

Description: Azure Active Directory B2C identity provider configuration.

Type:

```hcl
object({
    client_id              = string
    client_secret          = string
    allowed_tenant         = string
    signin_tenant          = string
    authority              = string
    signin_policy          = string
    signup_policy          = string
    profile_editing_policy = optional(string)
    password_reset_policy  = optional(string)
  })
```

Default: `null`

### <a name="input_identity_provider_facebook"></a> [identity\_provider\_facebook](#input\_identity\_provider\_facebook)

Description: Facebook identity provider configuration.

Type:

```hcl
object({
    app_id     = string
    app_secret = string
  })
```

Default: `null`

### <a name="input_identity_provider_google"></a> [identity\_provider\_google](#input\_identity\_provider\_google)

Description: Google identity provider configuration.

Type:

```hcl
object({
    client_id     = string
    client_secret = string
  })
```

Default: `null`

### <a name="input_identity_provider_microsoft"></a> [identity\_provider\_microsoft](#input\_identity\_provider\_microsoft)

Description: Microsoft account identity provider configuration.

Type:

```hcl
object({
    client_id     = string
    client_secret = string
  })
```

Default: `null`

### <a name="input_identity_provider_twitter"></a> [identity\_provider\_twitter](#input\_identity\_provider\_twitter)

Description: Twitter identity provider configuration.

Type:

```hcl
object({
    api_key        = string
    api_secret_key = string
  })
```

Default: `null`

### <a name="input_identity_type"></a> [identity\_type](#input\_identity\_type)

Description: Managed identity type for the API Management service. One of `SystemAssigned`, `UserAssigned`, `SystemAssigned, UserAssigned`, or empty to disable.

Type: `string`

Default: `""`

### <a name="input_location"></a> [location](#input\_location)

Description: Location of the resource group in which the API Management service will be created, if not set it will be the same as the resource group.

Type: `string`

Default: `""`

### <a name="input_loggers"></a> [loggers](#input\_loggers)

Description: Loggers attached to the API Management service. Provide exactly one of `application_insights` or `eventhub`.

Type:

```hcl
list(object({
    name        = string
    resource_id = optional(string)
    buffered    = optional(bool, true)
    description = optional(string)
    application_insights = optional(object({
      instrumentation_key = string
    }))
    eventhub = optional(object({
      name                             = string
      connection_string                = optional(string)
      endpoint_uri                     = optional(string)
      user_assigned_identity_client_id = optional(string)
    }))
  }))
```

Default: `[]`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_min_api_version"></a> [min\_api\_version](#input\_min\_api\_version)

Description: Minimum control-plane API version permitted for the API Management service (e.g. `2021-08-01`).

Type: `string`

Default: `""`

### <a name="input_named_values"></a> [named\_values](#input\_named\_values)

Description: Service-scoped named values usable from policies. Either `value` or `value_from_key_vault` must be provided.

Type:

```hcl
list(object({
    name         = string
    display_name = string
    value        = optional(string)
    secret       = optional(bool, false)
    tags         = optional(list(string))
    value_from_key_vault = optional(object({
      secret_id          = string
      identity_client_id = optional(string)
    }))
  }))
```

Default: `[]`

### <a name="input_notification_recipient_emails"></a> [notification\_recipient\_emails](#input\_notification\_recipient\_emails)

Description: Recipient email addresses subscribed to notification types.

Type:

```hcl
list(object({
    notification_type = string
    email             = string
  }))
```

Default: `[]`

### <a name="input_notification_recipient_users"></a> [notification\_recipient\_users](#input\_notification\_recipient\_users)

Description: Recipient users subscribed to notification types. `user_id` may reference a user managed by this module by key or an externally-managed user by ID.

Type:

```hcl
list(object({
    notification_type = string
    user_id           = string
  }))
```

Default: `[]`

### <a name="input_notification_sender_email"></a> [notification\_sender\_email](#input\_notification\_sender\_email)

Description: Email address used as the sender for notifications emitted by the API Management service.

Type: `string`

Default: `""`

### <a name="input_openid_connect_providers"></a> [openid\_connect\_providers](#input\_openid\_connect\_providers)

Description: OpenID Connect identity providers.

Type:

```hcl
list(object({
    name              = string
    display_name      = string
    client_id         = string
    client_secret     = string
    metadata_endpoint = string
    description       = optional(string)
  }))
```

Default: `[]`

### <a name="input_policy"></a> [policy](#input\_policy)

Description: Global service policy. Provide either `xml_content` or `xml_link`.

Type:

```hcl
object({
    xml_content = optional(string)
    xml_link    = optional(string)
  })
```

Default: `null`

### <a name="input_products"></a> [products](#input\_products)

Description: Products to expose APIs through. `groups` and `tags` may reference managed entries by name (key) or external/built-in entries by their literal name. `policy` attaches a product-scoped policy.

Type:

```hcl
list(object({
    product_id            = string
    display_name          = string
    subscription_required = bool
    published             = bool
    approval_required     = optional(bool)
    description           = optional(string)
    terms                 = optional(string)
    subscriptions_limit   = optional(number)
    groups                = optional(list(string), [])
    tags                  = optional(list(string), [])
    policy = optional(object({
      xml_content = optional(string)
      xml_link    = optional(string)
    }))
  }))
```

Default: `[]`

### <a name="input_public_network_access_enabled"></a> [public\_network\_access\_enabled](#input\_public\_network\_access\_enabled)

Description: Whether public network access is enabled for the API Management service.

Type: `bool`

Default: `true`

### <a name="input_redis_caches"></a> [redis\_caches](#input\_redis\_caches)

Description: External Redis caches associated with the API Management service for caching policies.

Type:

```hcl
list(object({
    name              = string
    connection_string = string
    cache_location    = optional(string)
    redis_cache_id    = optional(string)
    description       = optional(string)
  }))
```

Default: `[]`

### <a name="input_sku_name"></a> [sku\_name](#input\_sku\_name)

Description: Composite SKU name of the API Management service in the form `<Tier>_<Capacity>` (e.g. `Developer_1`, `Premium_2`).

Type: `string`

Default: `"Developer_1"`

### <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id)

Description: Subnet ID into which the API Management service is deployed. Required when `virtual_network_type` is not `None`.

Type: `string`

Default: `""`

### <a name="input_subscriptions"></a> [subscriptions](#input\_subscriptions)

Description: API Management subscriptions at the service root. `subscription_id` is required and used as the Terraform for\_each key — display names are not unique enough. `api_id` (when provided) must reference an externally-managed API — APIs are out of scope for this module.

Type:

```hcl
list(object({
    subscription_id = string
    display_name    = string
    user_id         = optional(string)
    product_id      = optional(string)
    api_id          = optional(string)
    state           = optional(string)
    primary_key     = optional(string)
    secondary_key   = optional(string)
    allow_tracing   = optional(bool)
  }))
```

Default: `[]`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: Tags to be applied to the API Management resources.

Type: `map(string)`

Default: `{}`

### <a name="input_user_assigned_identity_ids"></a> [user\_assigned\_identity\_ids](#input\_user\_assigned\_identity\_ids)

Description: List of user assigned identity IDs to associate with the API Management service.

Type: `list(string)`

Default: `[]`

### <a name="input_users"></a> [users](#input\_users)

Description: API Management users.

Type:

```hcl
list(object({
    user_id      = string
    first_name   = string
    last_name    = string
    email        = string
    state        = optional(string)
    note         = optional(string)
    password     = optional(string)
    confirmation = optional(string)
  }))
```

Default: `[]`

### <a name="input_virtual_network_type"></a> [virtual\_network\_type](#input\_virtual\_network\_type)

Description: Virtual network deployment mode for the API Management service. One of `None`, `External`, or `Internal`.

Type: `string`

Default: `"None"`

### <a name="input_zones"></a> [zones](#input\_zones)

Description: Availability zones for the API Management service. Only valid for Premium SKU.

Type: `list(string)`

Default: `[]`

## Outputs

The following outputs are exported:

### <a name="output_api_management"></a> [api\_management](#output\_api\_management)

Description: Full API Management service resource for advanced consumers.

### <a name="output_backends"></a> [backends](#output\_backends)

Description: Map of managed backends keyed by name with id, url, and name.

### <a name="output_developer_portal_url"></a> [developer\_portal\_url](#output\_developer\_portal\_url)

Description: Developer portal URL of the API Management service.

### <a name="output_gateway_url"></a> [gateway\_url](#output\_gateway\_url)

Description: Default gateway URL of the API Management service.

### <a name="output_groups"></a> [groups](#output\_groups)

Description: Map of managed group resource IDs keyed by name.

### <a name="output_id"></a> [id](#output\_id)

Description: Resource ID of the API Management service.

### <a name="output_identity"></a> [identity](#output\_identity)

Description: Managed identity block of the API Management service, when configured.

### <a name="output_location"></a> [location](#output\_location)

Description: Azure region of the API Management service.

### <a name="output_management_api_url"></a> [management\_api\_url](#output\_management\_api\_url)

Description: Management API URL of the API Management service.

### <a name="output_name"></a> [name](#output\_name)

Description: Name of the API Management service.

### <a name="output_named_values"></a> [named\_values](#output\_named\_values)

Description: Map of managed named value resource IDs keyed by name.

### <a name="output_private_ip_addresses"></a> [private\_ip\_addresses](#output\_private\_ip\_addresses)

Description: Private IP addresses assigned to the API Management service when deployed into a virtual network.

### <a name="output_products"></a> [products](#output\_products)

Description: Map of managed product resource IDs keyed by product\_id.

### <a name="output_public_ip_addresses"></a> [public\_ip\_addresses](#output\_public\_ip\_addresses)

Description: Public IP addresses assigned to the API Management service.

### <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name)

Description: Resource group containing the API Management service.

### <a name="output_scm_url"></a> [scm\_url](#output\_scm\_url)

Description: SCM endpoint URL of the API Management service.

## Resources

The following resources are used by this module:

- [azurerm_api_management.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management) (resource)
- [azurerm_api_management_backend.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_backend) (resource)
- [azurerm_api_management_certificate.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_certificate) (resource)
- [azurerm_api_management_custom_domain.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_custom_domain) (resource)
- [azurerm_api_management_diagnostic.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_diagnostic) (resource)
- [azurerm_api_management_email_template.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_email_template) (resource)
- [azurerm_api_management_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_group) (resource)
- [azurerm_api_management_identity_provider_aad.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_aad) (resource)
- [azurerm_api_management_identity_provider_aadb2c.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_aadb2c) (resource)
- [azurerm_api_management_identity_provider_facebook.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_facebook) (resource)
- [azurerm_api_management_identity_provider_google.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_google) (resource)
- [azurerm_api_management_identity_provider_microsoft.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_microsoft) (resource)
- [azurerm_api_management_identity_provider_twitter.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_identity_provider_twitter) (resource)
- [azurerm_api_management_logger.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_logger) (resource)
- [azurerm_api_management_named_value.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_named_value) (resource)
- [azurerm_api_management_notification_recipient_email.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_notification_recipient_email) (resource)
- [azurerm_api_management_notification_recipient_user.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_notification_recipient_user) (resource)
- [azurerm_api_management_openid_connect_provider.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_openid_connect_provider) (resource)
- [azurerm_api_management_policy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_policy) (resource)
- [azurerm_api_management_product.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_product) (resource)
- [azurerm_api_management_product_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_product_group) (resource)
- [azurerm_api_management_product_policy.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_product_policy) (resource)
- [azurerm_api_management_product_tag.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_product_tag) (resource)
- [azurerm_api_management_redis_cache.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_redis_cache) (resource)
- [azurerm_api_management_subscription.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_subscription) (resource)
- [azurerm_api_management_tag.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_tag) (resource)
- [azurerm_api_management_user.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_user) (resource)
- [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/api-management/azure"
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "template" {
  source = "../.."

  name                = "example-apim"
  resource_group_name = "example-rg"
  location            = "Germany West Central"
  sku_name            = "Developer_1"
  publisher_name      = "Example Org"
  publisher_email     = "platform@example.com"
  tags                = { environment = "test" }
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->
variable "name" {
  description = "Name of the API Management service."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group in which the API Management service will be created."
  type        = string
}

variable "location" {
  description = "Location of the resource group in which the API Management service will be created, if not set it will be the same as the resource group."
  type        = string
  default     = ""
}

variable "sku_name" {
  description = "Composite SKU name of the API Management service in the form `<Tier>_<Capacity>` (e.g. `Developer_1`, `Premium_2`)."
  type        = string
  default     = "Developer_1"
}

variable "publisher_name" {
  description = "Publisher name visible in the developer portal and email notifications."
  type        = string
}

variable "publisher_email" {
  description = "Publisher email used as the default sender address for notifications."
  type        = string
}

variable "tags" {
  description = "Tags to be applied to the API Management resources."
  type        = map(string)
  default     = {}
}

variable "identity_type" {
  description = "Managed identity type for the API Management service. One of `SystemAssigned`, `UserAssigned`, `SystemAssigned, UserAssigned`, or empty to disable."
  type        = string
  default     = ""
}

variable "user_assigned_identity_ids" {
  description = "List of user assigned identity IDs to associate with the API Management service."
  type        = list(string)
  default     = []
}

variable "virtual_network_type" {
  description = "Virtual network deployment mode for the API Management service. One of `None`, `External`, or `Internal`."
  type        = string
  default     = "None"
}

variable "subnet_id" {
  description = "Subnet ID into which the API Management service is deployed. Required when `virtual_network_type` is not `None`."
  type        = string
  default     = ""
}

variable "public_network_access_enabled" {
  description = "Whether public network access is enabled for the API Management service."
  type        = bool
  default     = true
}

variable "min_api_version" {
  description = "Minimum control-plane API version permitted for the API Management service (e.g. `2021-08-01`)."
  type        = string
  default     = ""
}

variable "notification_sender_email" {
  description = "Email address used as the sender for notifications emitted by the API Management service."
  type        = string
  default     = ""
}

variable "client_certificate_enabled" {
  description = "Whether client certificate authentication is enforced at the gateway. Only valid for Consumption SKU."
  type        = bool
  default     = false
}

variable "gateway_disabled" {
  description = "Whether the gateway is disabled in regions other than the primary. Only valid for multi-region deployments."
  type        = bool
  default     = false
}

variable "zones" {
  description = "Availability zones for the API Management service. Only valid for Premium SKU."
  type        = list(string)
  default     = []
}

variable "policy" {
  description = "Global service policy. Provide either `xml_content` or `xml_link`."
  type = object({
    xml_content = optional(string)
    xml_link    = optional(string)
  })
  default = null
}

variable "custom_domains" {
  description = "Custom domain configuration for the API Management endpoints. Each list entry binds a hostname (and optional certificate material) to the corresponding endpoint."
  type = object({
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
  default = null
}

variable "identity_provider_aad" {
  description = "Azure Active Directory identity provider configuration."
  type = object({
    client_id       = string
    client_secret   = string
    allowed_tenants = list(string)
    client_library  = optional(string)
    signin_tenant   = optional(string)
  })
  default = null
}

variable "identity_provider_aadb2c" {
  description = "Azure Active Directory B2C identity provider configuration."
  type = object({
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
  default = null
}

variable "identity_provider_google" {
  description = "Google identity provider configuration."
  type = object({
    client_id     = string
    client_secret = string
  })
  default = null
}

variable "identity_provider_facebook" {
  description = "Facebook identity provider configuration."
  type = object({
    app_id     = string
    app_secret = string
  })
  default = null
}

variable "identity_provider_microsoft" {
  description = "Microsoft account identity provider configuration."
  type = object({
    client_id     = string
    client_secret = string
  })
  default = null
}

variable "identity_provider_twitter" {
  description = "Twitter identity provider configuration."
  type = object({
    api_key        = string
    api_secret_key = string
  })
  default = null
}

variable "openid_connect_providers" {
  description = "OpenID Connect identity providers."
  type = list(object({
    name              = string
    display_name      = string
    client_id         = string
    client_secret     = string
    metadata_endpoint = string
    description       = optional(string)
  }))
  default = []
}

variable "certificates" {
  description = "Service-scoped certificates available to APIM policies and backends."
  type = list(object({
    name                         = string
    data                         = optional(string)
    password                     = optional(string)
    key_vault_secret_id          = optional(string)
    key_vault_identity_client_id = optional(string)
  }))
  default = []
}

variable "named_values" {
  description = "Service-scoped named values usable from policies. Either `value` or `value_from_key_vault` must be provided."
  type = list(object({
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
  default = []
}

variable "backends" {
  description = "Service-scoped backends used by APIs and policies."
  type = list(object({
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
  default = []
}

variable "loggers" {
  description = "Loggers attached to the API Management service. Provide exactly one of `application_insights` or `eventhub`."
  type = list(object({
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
  default = []
}

variable "diagnostics" {
  description = "Service-level diagnostic identifiers (typically `applicationinsights` or `azuremonitor`). `api_management_logger_id` references a logger managed externally or by this module."
  type = list(object({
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
  default = []
}

variable "products" {
  description = "Products to expose APIs through. `groups` and `tags` may reference managed entries by name (key) or external/built-in entries by their literal name. `policy` attaches a product-scoped policy."
  type = list(object({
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
  default = []
}

variable "groups" {
  description = "API Management groups."
  type = list(object({
    name         = string
    display_name = string
    description  = optional(string)
    external_id  = optional(string)
    type         = optional(string)
  }))
  default = []
}

variable "users" {
  description = "API Management users."
  type = list(object({
    user_id      = string
    first_name   = string
    last_name    = string
    email        = string
    state        = optional(string)
    note         = optional(string)
    password     = optional(string)
    confirmation = optional(string)
  }))
  default = []
}

variable "subscriptions" {
  description = "API Management subscriptions at the service root. `subscription_id` is required and used as the Terraform for_each key — display names are not unique enough. `api_id` (when provided) must reference an externally-managed API — APIs are out of scope for this module."
  type = list(object({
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
  default = []
}

variable "api_tags" {
  description = "API Management tags (the APIM-scoped tag entity, distinct from Azure resource tags)."
  type = list(object({
    name         = string
    display_name = optional(string)
  }))
  default = []
}

variable "email_templates" {
  description = "Overridden API Management email templates."
  type = list(object({
    template_name = string
    subject       = string
    body          = string
  }))
  default = []
}

variable "notification_recipient_emails" {
  description = "Recipient email addresses subscribed to notification types."
  type = list(object({
    notification_type = string
    email             = string
  }))
  default = []
}

variable "notification_recipient_users" {
  description = "Recipient users subscribed to notification types. `user_id` may reference a user managed by this module by key or an externally-managed user by ID."
  type = list(object({
    notification_type = string
    user_id           = string
  }))
  default = []
}

variable "redis_caches" {
  description = "External Redis caches associated with the API Management service for caching policies."
  type = list(object({
    name              = string
    connection_string = string
    cache_location    = optional(string)
    redis_cache_id    = optional(string)
    description       = optional(string)
  }))
  default = []
}

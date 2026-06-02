resource "azurerm_api_management_identity_provider_aad" "this" {
  count = var.identity_provider_aad != null ? 1 : 0

  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  client_id           = var.identity_provider_aad.client_id
  client_secret       = var.identity_provider_aad.client_secret
  allowed_tenants     = var.identity_provider_aad.allowed_tenants
  client_library      = var.identity_provider_aad.client_library
  signin_tenant       = var.identity_provider_aad.signin_tenant

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aad"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aad"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aad"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aad"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_identity_provider_aadb2c" "this" {
  count = var.identity_provider_aadb2c != null ? 1 : 0

  resource_group_name    = data.azurerm_resource_group.this.name
  api_management_name    = azurerm_api_management.this.name
  client_id              = var.identity_provider_aadb2c.client_id
  client_secret          = var.identity_provider_aadb2c.client_secret
  allowed_tenant         = var.identity_provider_aadb2c.allowed_tenant
  signin_tenant          = var.identity_provider_aadb2c.signin_tenant
  authority              = var.identity_provider_aadb2c.authority
  signin_policy          = var.identity_provider_aadb2c.signin_policy
  signup_policy          = var.identity_provider_aadb2c.signup_policy
  profile_editing_policy = var.identity_provider_aadb2c.profile_editing_policy
  password_reset_policy  = var.identity_provider_aadb2c.password_reset_policy

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aadb2c"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aadb2c"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aadb2c"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_aadb2c"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_identity_provider_google" "this" {
  count = var.identity_provider_google != null ? 1 : 0

  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  client_id           = var.identity_provider_google.client_id
  client_secret       = var.identity_provider_google.client_secret

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_google"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_google"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_google"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_google"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_identity_provider_facebook" "this" {
  count = var.identity_provider_facebook != null ? 1 : 0

  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  app_id              = var.identity_provider_facebook.app_id
  app_secret          = var.identity_provider_facebook.app_secret

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_facebook"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_facebook"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_facebook"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_facebook"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_identity_provider_microsoft" "this" {
  count = var.identity_provider_microsoft != null ? 1 : 0

  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  client_id           = var.identity_provider_microsoft.client_id
  client_secret       = var.identity_provider_microsoft.client_secret

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_microsoft"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_microsoft"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_microsoft"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_microsoft"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

resource "azurerm_api_management_identity_provider_twitter" "this" {
  count = var.identity_provider_twitter != null ? 1 : 0

  resource_group_name = data.azurerm_resource_group.this.name
  api_management_name = azurerm_api_management.this.name
  api_key             = var.identity_provider_twitter.api_key
  api_secret_key      = var.identity_provider_twitter.api_secret_key

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_twitter"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_twitter"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_twitter"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_api_management_identity_provider_twitter"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}

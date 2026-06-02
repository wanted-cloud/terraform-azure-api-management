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

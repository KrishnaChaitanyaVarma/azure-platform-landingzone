data "azurerm_subscription" "current" {}

resource "azurerm_role_assignment" "reader" {
  scope                = data.azurerm_subscription.current.id
  role_definition_name = "Reader"
  principal_id         = "4b62d1e3-0eb3-48d6-b7dd-c8be504e7275"
}
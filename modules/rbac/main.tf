data "azurerm_management_group" "target" {
  name = var.management_group_name
}

resource "azurerm_role_assignment" "reader" {
  scope                = data.azurerm_management_group.target.id
  role_definition_name = "Reader"
  principal_id         = var.principal_id
}
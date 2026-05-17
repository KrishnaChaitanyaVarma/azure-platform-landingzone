resource "azurerm_management_lock" "rg_lock" {
  name       = "resource-group-lock"
  scope      = azurerm_resource_group.rg.id
  lock_level = "CanNotDelete"
  notes      = "Prevents accidental deletion"
}
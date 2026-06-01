resource "azurerm_management_lock" "rg_lock" {
  name       = "resource-group-lock"
  scope      = var.resource_group_id
  lock_level = "CanNotDelete"
  notes      = "Prevents accidental deletion"
}
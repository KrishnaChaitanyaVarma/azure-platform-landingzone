resource "azurerm_resource_group" "rg" {
  name     = var.name
  location = var.location

  tags = {
    CostCenter = var.costcenter
    Environment = var.environment
    Owner       = var.owner
  }
}
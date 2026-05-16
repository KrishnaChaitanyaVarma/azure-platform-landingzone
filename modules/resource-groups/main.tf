resource "azurerm_resource_group" "rg" {
  name     = var.name
  location = var.location

  tags = {
    CostCenter = "IT"
    Environment = "Dev"
    Owner = "Chaitanya"
  }
}
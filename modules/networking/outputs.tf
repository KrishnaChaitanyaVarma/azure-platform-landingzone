output "hub_vnet_id" {
  value = azurerm_virtual_network.hub.id
}

output "dev_vnet_id" {
  value = azurerm_virtual_network.dev_spoke.id
}

output "prod_vnet_id" {
  value = azurerm_virtual_network.prod_spoke.id
}
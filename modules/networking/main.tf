# ============================
# RESOURCE GROUPS
# ============================

resource "azurerm_resource_group" "hub" {
  name     = "rg-network-hub"
  location = var.location
}

resource "azurerm_resource_group" "dev" {
  name     = "rg-network-dev"
  location = var.location
}

resource "azurerm_resource_group" "prod" {
  name     = "rg-network-prod"
  location = var.location
}

# ============================
# HUB VNET
# ============================

resource "azurerm_virtual_network" "hub" {
  name                = "vnet-hub"
  location            = var.location
  resource_group_name = azurerm_resource_group.hub.name

  address_space = [
    "10.0.0.0/16"
  ]
}

# ============================
# DEV SPOKE
# ============================

resource "azurerm_virtual_network" "dev_spoke" {
  name                = "vnet-dev-spoke"
  location            = var.location
  resource_group_name = azurerm_resource_group.dev.name

  address_space = [
    "10.1.0.0/16"
  ]
}

# ============================
# PROD SPOKE
# ============================

resource "azurerm_virtual_network" "prod_spoke" {
  name                = "vnet-prod-spoke"
  location            = var.location
  resource_group_name = azurerm_resource_group.prod.name

  address_space = [
    "10.2.0.0/16"
  ]
}

# ============================
# HUB <-> DEV PEERING
# ============================

resource "azurerm_virtual_network_peering" "hub_to_dev" {
  name                      = "hub-to-dev"
  resource_group_name       = azurerm_resource_group.hub.name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.dev_spoke.id
}

resource "azurerm_virtual_network_peering" "dev_to_hub" {
  name                      = "dev-to-hub"
  resource_group_name       = azurerm_resource_group.dev.name
  virtual_network_name      = azurerm_virtual_network.dev_spoke.name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
}

# ============================
# HUB <-> PROD PEERING
# ============================

resource "azurerm_virtual_network_peering" "hub_to_prod" {
  name                      = "hub-to-prod"
  resource_group_name       = azurerm_resource_group.hub.name
  virtual_network_name      = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.prod_spoke.id
}

resource "azurerm_virtual_network_peering" "prod_to_hub" {
  name                      = "prod-to-hub"
  resource_group_name       = azurerm_resource_group.prod.name
  virtual_network_name      = azurerm_virtual_network.prod_spoke.name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
}
# ============================
# RESOURCE GROUPS
# ============================

resource "azurerm_resource_group" "hub" {
  name     = "rg-network-hub"
  location = var.location

  tags = {
    CostCenter  = "IT"
    Environment = "Shared"
    Owner       = "Chaitanya"
  }
}

resource "azurerm_resource_group" "dev" {
  name     = "rg-network-dev"
  location = var.location

  tags = {
    CostCenter  = "IT"
    Environment = "Dev"
    Owner       = "Chaitanya"
  }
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

  tags = {
    CostCenter  = "IT"
    Environment = "Shared"
    Owner       = "Chaitanya"
  }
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

  tags = {
    CostCenter  = "IT"
    Environment = "Dev"
    Owner       = "Chaitanya"
  }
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
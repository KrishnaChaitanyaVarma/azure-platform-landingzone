# ============================
# MONITORING RESOURCE GROUP
# ============================

resource "azurerm_resource_group" "monitoring" {
  name     = "rg-monitoring"
  location = var.location

  tags = {
    CostCenter  = "IT"
    Environment = "Shared"
    Owner       = "Chaitanya"
  }
}

# ============================
# LOG ANALYTICS WORKSPACE
# ============================

resource "azurerm_log_analytics_workspace" "law" {
  name                = "law-platform-monitoring"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring.name

  sku               = "PerGB2018"
  retention_in_days = 30

  tags = {
    CostCenter  = "IT"
    Environment = "Shared"
    Owner       = "Chaitanya"
  }
}
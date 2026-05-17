# Require CostCenter Tag Policy
resource "azurerm_policy_definition" "require_costcenter_tag" {
  name         = "require-costcenter-tag"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Require CostCenter Tag"

  policy_rule = jsonencode({
    if = {
      field  = "tags['CostCenter']"
      exists = "false"
    }
    then = {
      effect = "deny"
    }
  })
}

# Allowed Regions Policy
resource "azurerm_policy_definition" "allowed_regions" {
  name         = "allowed-regions"
  policy_type  = "Custom"
  mode         = "Indexed"
  display_name = "Allowed Azure Regions"

  policy_rule = jsonencode({
    if = {
      not = {
        field = "location"
        in    = ["centralindia", "southindia"]
      }
    }
    then = {
      effect = "deny"
    }
  })
}

# Get current subscription
data "azurerm_subscription" "current" {}

# Assign CostCenter Tag Policy to subscription
resource "azurerm_subscription_policy_assignment" "costcenter_assignment" {
  name                 = "require-costcenter-tag"
  subscription_id      = data.azurerm_subscription.current.id
  policy_definition_id = azurerm_policy_definition.require_costcenter_tag.id
}

# Assign Allowed Regions Policy to subscription
resource "azurerm_subscription_policy_assignment" "allowed_regions_assignment" {
  name                 = "allowed-regions-assignment"
  subscription_id      = data.azurerm_subscription.current.id
  policy_definition_id = azurerm_policy_definition.allowed_regions.id
}
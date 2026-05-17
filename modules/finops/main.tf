data "azurerm_subscription" "current" {}

resource "azurerm_consumption_budget_subscription" "monthly_budget" {
  name            = "monthly-budget"
  subscription_id = data.azurerm_subscription.current.id

  amount     = 200
  time_grain = "Monthly"

  notification {
    enabled        = true
    threshold      = 80
    operator       = "GreaterThan"
    threshold_type = "Actual"

    contact_emails = [
      "cvarma142@gmail.com"
    ]
  }
}
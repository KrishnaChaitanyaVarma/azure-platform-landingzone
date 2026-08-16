data "azurerm_subscription" "current" {}

resource "azurerm_consumption_budget_subscription" "monthly_budget" {
  name            = "monthly-budget1"
  subscription_id = data.azurerm_subscription.current.id

  amount     = 200
  time_grain = "Monthly"

  time_period {
  start_date = "2026-06-01T00:00:00Z"
  end_date   = "2027-05-31T23:59:59Z"
  }

  notification {
    enabled        = true
    threshold      = 80
    operator       = "GreaterThan"
    threshold_type = "Actual"

    contact_emails = [
      var.budget_contact_email
    ]
  }
}

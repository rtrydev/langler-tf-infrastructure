mock_provider "aws" {}

variables {
  name = "langler-prod"
}

run "plans_monthly_budget_visible_with_no_notifications" {
  command = plan

  assert {
    condition     = aws_budgets_budget.monthly.limit_amount == "10" && aws_budgets_budget.monthly.limit_unit == "USD"
    error_message = "The default monthly budget must be $10."
  }

  assert {
    condition     = length(aws_budgets_budget.monthly.notification) == 0
    error_message = "The budget must not send notifications; it exists only to be visible in the AWS Budgets console."
  }
}

run "rejects_non_positive_budget" {
  command = plan

  variables {
    monthly_budget_usd = "0"
  }

  expect_failures = [var.monthly_budget_usd]
}

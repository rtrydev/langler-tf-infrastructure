# monitoring

`aws_budgets_budget.monthly` is a COST budget (`monthly_budget_usd`, default $10) with no notification blocks — it shows spend-to-date and forecast in the AWS Budgets console without emailing anyone.

## Inputs

| Name | Type | Description |
|---|---|---|
| `name` | `string` | Resource name prefix |
| `monthly_budget_usd` | `string` | Monthly cost budget in USD, console-visible only (default `10`) |

## Outputs

None.

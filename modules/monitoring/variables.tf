variable "name" {
  description = "Name prefix for monitoring resources"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{3,64}$", var.name))
    error_message = "name must contain 3-64 lowercase letters, digits, or hyphens."
  }
}

variable "monthly_budget_usd" {
  description = "Monthly AWS cost budget in USD, visible in the AWS Budgets console; no notification is sent"
  type        = string
  default     = "10"

  validation {
    condition     = can(tonumber(var.monthly_budget_usd)) && tonumber(var.monthly_budget_usd) > 0
    error_message = "monthly_budget_usd must be a positive number expressed as a string."
  }
}

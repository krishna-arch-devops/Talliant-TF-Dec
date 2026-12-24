variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "cloudwatch_log_group" {
  type = map(object({
    name              = optional(string)
    log_group_class   = optional(string)
    retention_in_days = optional(number)
  }))
  default  = {}
  nullable = false
}

variable "cloudwatch_metric_alarm" {
  type = map(object({
    alarm_name                = string
    comparison_operator       = optional(string)
    evaluation_periods        = optional(number)
    metric_name               = optional(string)
    namespace                 = optional(string)
    period                    = optional(number)
    statistic                 = optional(string)
    threshold                 = optional(number)
    treat_missing_data        = optional(string)
    datapoints_to_alarm       = optional(number)
    actions_enabled           = optional(bool)
    alarm_actions             = optional(set(string))
    ok_actions                = optional(set(string))
    insufficient_data_actions = optional(set(string))
    dimensions                = optional(map(string))
    unit                      = optional(string)
  }))
  default  = {}
  nullable = false
}

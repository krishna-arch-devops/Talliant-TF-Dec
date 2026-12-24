variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "appautoscaling_policy" {
  type = map(object({
    name               = string
    policy_type        = optional(string)
    resource_id        = string
    scalable_dimension = string
    service_namespace  = string
    target_tracking_scaling_policy_configuration = optional(list(object({
      target_value       = number
      scale_out_cooldown = optional(number)
      disable_scale_in   = optional(bool)
      predefined_metric_specification = optional(list(object({
        predefined_metric_type = string
      })), [])
      scale_in_cooldown = optional(number)
    })), [])
    step_scaling_policy_configuration = optional(list(object({
      adjustment_type         = optional(string)
      cooldown                = optional(number)
      metric_aggregation_type = optional(string)
      step_adjustment = optional(list(object({
        scaling_adjustment          = number
        metric_interval_upper_bound = optional(string)
      })), [])
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "appautoscaling_target" {
  description = "Scaling bounds and suspension flags for service resource IDs."
  type = map(object({
    max_capacity       = number
    min_capacity       = number
    resource_id        = string
    scalable_dimension = string
    service_namespace  = string
    role_arn           = optional(string)
    suspended_state = optional(list(object({
      dynamic_scaling_in_suspended  = optional(bool)
      dynamic_scaling_out_suspended = optional(bool)
      scheduled_scaling_suspended   = optional(bool)
    })), [])
  }))
  default  = {}
  nullable = false
}

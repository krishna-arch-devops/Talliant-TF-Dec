variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "lambda_function" {
  description = "ZIP functions with recorded content hashes. The root supplies package paths and environment bindings."
  type = map(object({
    function_name    = string
    role             = string
    handler          = optional(string)
    runtime          = optional(string)
    timeout          = optional(number)
    memory_size      = optional(number)
    architectures    = optional(list(string))
    package_type     = optional(string)
    filename         = optional(string)
    source_code_hash = optional(string)
    tracing_config = optional(list(object({
      mode = string
    })), [])
    ephemeral_storage = optional(list(object({
      size = optional(number)
    })), [])
    environment = optional(list(object({
      variables = optional(map(string))
    })), [])
    logging_config = optional(list(object({
      log_format = string
      log_group  = optional(string)
    })), [])
    layers = optional(list(string))
    vpc_config = optional(list(object({
      subnet_ids                  = set(string)
      security_group_ids          = set(string)
      ipv6_allowed_for_dual_stack = optional(bool)
    })), [])
  }))
  default   = {}
  nullable  = false
  sensitive = true
}

variable "scheduler_schedule" {
  description = "Schedules with local Lambda keys or externally owned target ARNs. Preserve the distinction between null and an empty JSON payload."
  type = map(object({
    name                         = optional(string)
    group_name                   = optional(string)
    state                        = optional(string)
    schedule_expression          = string
    schedule_expression_timezone = optional(string)
    start_date                   = optional(string)
    action_after_completion      = optional(string)
    flexible_time_window = list(object({
      mode = string
    }))
    target = list(object({
      function_key = optional(string)
      arn          = optional(string)
      role_arn     = string
      input        = optional(string)
      retry_policy = optional(list(object({
        maximum_event_age_in_seconds = optional(number)
        maximum_retry_attempts       = optional(number)
      })), [])
    }))
  }))
  default   = {}
  nullable  = false
  sensitive = true
}

variable "cloudwatch_event_rule" {
  type = map(object({
    name           = optional(string)
    description    = optional(string)
    event_bus_name = optional(string)
    event_pattern  = optional(string)
    state          = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "cloudwatch_event_target" {
  description = "Targets reference a rule_key in cloudwatch_event_rule."
  type = map(object({
    arn            = string
    target_id      = optional(string)
    role_arn       = optional(string)
    rule_key       = string
    event_bus_name = optional(string)
  }))
  default  = {}
  nullable = false
}

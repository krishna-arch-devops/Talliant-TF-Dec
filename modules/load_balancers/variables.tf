variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "lb" {
  type = map(object({
    name                             = optional(string)
    load_balancer_type               = optional(string)
    ip_address_type                  = optional(string)
    security_groups                  = optional(set(string))
    internal                         = optional(bool)
    subnets                          = optional(set(string))
    enable_deletion_protection       = optional(bool)
    enable_cross_zone_load_balancing = optional(bool)
    idle_timeout                     = optional(number)
    drop_invalid_header_fields       = optional(bool)
    enable_http2                     = optional(bool)
  }))
  default  = {}
  nullable = false
}

variable "lb_listener" {
  description = "Listeners select a local load_balancer_key and forward to local target group keys or external ARNs."
  type = map(object({
    load_balancer_key = string
    port              = optional(number)
    protocol          = optional(string)
    default_action = list(object({
      type  = string
      order = optional(number)
      forward = optional(list(object({
        target_group = list(object({
          target_group_key = optional(string)
          arn              = optional(string)
          weight           = optional(number)
        }))
        stickiness = optional(list(object({
          enabled  = optional(bool)
          duration = number
        })), [])
      })), [])
      redirect = optional(list(object({
        protocol    = optional(string)
        port        = optional(string)
        host        = optional(string)
        path        = optional(string)
        query       = optional(string)
        status_code = string
      })), [])
    }))
    ssl_policy      = optional(string)
    certificate_arn = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "lb_listener_rule" {
  description = "Listener rules reference their parent by listener_key. Priorities are scoped to that listener."
  type = map(object({
    listener_key = string
    priority     = optional(number)
    action = list(object({
      type  = string
      order = optional(number)
      forward = optional(list(object({
        target_group = list(object({
          target_group_key = optional(string)
          arn              = optional(string)
          weight           = optional(number)
        }))
        stickiness = optional(list(object({
          enabled  = optional(bool)
          duration = number
        })), [])
      })), [])
    }))
    condition = list(object({
      host_header = optional(list(object({
        values = optional(set(string))
      })), [])
      path_pattern = optional(list(object({
        values = optional(set(string))
      })), [])
    }))
  }))
  default  = {}
  nullable = false
}

variable "lb_target_group" {
  type = map(object({
    name             = optional(string)
    port             = optional(number)
    protocol         = optional(string)
    vpc_id           = optional(string)
    target_type      = optional(string)
    protocol_version = optional(string)
    ip_address_type  = optional(string)
    health_check = optional(list(object({
      enabled             = optional(bool)
      protocol            = optional(string)
      port                = optional(string)
      path                = optional(string)
      interval            = optional(number)
      timeout             = optional(number)
      healthy_threshold   = optional(number)
      unhealthy_threshold = optional(number)
      matcher             = optional(string)
    })), [])
    deregistration_delay = optional(string)
  }))
  default  = {}
  nullable = false
}

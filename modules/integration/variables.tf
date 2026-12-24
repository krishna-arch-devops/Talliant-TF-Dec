variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "service_discovery_http_namespace" {
  type = map(object({
    name        = string
    description = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "sns_topic" {
  type = map(object({
    name           = optional(string)
    policy         = optional(string)
    display_name   = optional(string)
    tags           = optional(map(string))
    tracing_config = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "service_discovery_private_dns_namespace" {
  type = map(object({
    name        = string
    vpc         = string
    description = optional(string)
  }))
  default  = {}
  nullable = false
}

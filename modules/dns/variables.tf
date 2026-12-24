variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "route53_zone" {
  type = map(object({
    name          = string
    force_destroy = optional(bool)
  }))
  default  = {}
  nullable = false
}

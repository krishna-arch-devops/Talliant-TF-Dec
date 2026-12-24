variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "acm_certificate" {
  type = map(object({
    domain_name               = optional(string)
    subject_alternative_names = optional(set(string))
    validation_method         = optional(string)
    key_algorithm             = optional(string)
  }))
  default  = {}
  nullable = false
}

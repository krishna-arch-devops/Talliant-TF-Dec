variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "kms_alias" {
  type = map(object({
    name          = optional(string)
    target_key_id = string
  }))
  default  = {}
  nullable = false
}

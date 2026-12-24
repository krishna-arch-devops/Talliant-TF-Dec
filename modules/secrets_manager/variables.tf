variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "secretsmanager_secret" {
  description = "Secret metadata only. Secret values and versions remain external."
  type = map(object({
    name        = optional(string)
    description = optional(string)
    tags        = optional(map(string))
  }))
  default  = {}
  nullable = false
}

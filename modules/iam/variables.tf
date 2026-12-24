variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "iam_policy" {
  type = map(object({
    name   = optional(string)
    path   = optional(string)
    policy = string
  }))
  default  = {}
  nullable = false
}

variable "iam_role" {
  type = map(object({
    name                 = optional(string)
    path                 = optional(string)
    max_session_duration = optional(number)
    assume_role_policy   = string
    tags                 = optional(map(string))
    description          = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "iam_role_policy" {
  description = "Inline documents attached by role_key to roles in this module."
  type = map(object({
    name     = optional(string)
    role_key = string
    policy   = string
  }))
  default  = {}
  nullable = false
}

variable "iam_role_policy_attachment" {
  description = "Use policy_key for a policy in this module or policy_arn for an existing external policy."
  type = map(object({
    role_key   = string
    policy_key = optional(string)
    policy_arn = optional(string)
  }))
  default  = {}
  nullable = false
}

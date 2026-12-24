variable "repositories" {
  description = "Existing repository names mapped to their observed scan-on-push setting."
  type        = map(bool)
}

variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "repository_policies" {
  description = "Existing repository policies by ECR repository name."
  type        = map(string)
  default     = {}
}

variable "lifecycle_policies" {
  description = "Existing lifecycle policies by ECR repository name."
  type        = map(string)
  default     = {}
}

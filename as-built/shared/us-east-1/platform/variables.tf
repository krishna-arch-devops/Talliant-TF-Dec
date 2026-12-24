variable "adoption_approved" {
  description = "Leave false until this root is approved for adoption."
  type        = bool
  nullable    = false
  default     = false
}

variable "ecs_container_definitions" {
  description = "Complete ECS container definitions as JSON array strings by family:revision. Required bindings are listed in containers/expected.json."
  type        = map(string)
  sensitive   = true
  nullable    = false
}

variable "lambda_artifacts" {
  description = "Local deployment ZIP paths by function name. Each archive must match its recorded SHA-256 digest."
  type        = map(string)
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key in [
      "manual_interview_lamda",
    ] : try(var.lambda_artifacts[key] != null, false)])
    error_message = "Supply all reviewed lambda_artifacts entries listed in docs/unresolved-inputs.csv."
  }
}

variable "lambda_environment" {
  description = "Lambda environment settings by function and variable name. Supply through secure configuration."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key, required in {
      "manual_interview_lamda" = ["API_KEY", "BACKEND_BASE_URL", "TENANTS", "TALLIANT_MONGO_URI"]
    } : alltrue([for field in required : try(var.lambda_environment[key][field] != null, false)])])
    error_message = "Supply all reviewed lambda_environment entries listed in docs/unresolved-inputs.csv."
  }
}

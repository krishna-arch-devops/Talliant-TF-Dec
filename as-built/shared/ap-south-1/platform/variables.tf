variable "adoption_approved" {
  description = "Leave false until this root is approved for adoption."
  type        = bool
  nullable    = false
  default     = false
}

variable "codebuild_buildspec" {
  description = "Buildspec path or approved inline definition by CodeBuild project. Use null only for a confirmed project default."
  type        = map(string)
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key in [
      "Talliantwebsite-api",
    ] : contains(keys(var.codebuild_buildspec), key)])
    error_message = "Supply all reviewed codebuild_buildspec entries listed in docs/unresolved-inputs.csv."
  }
}

variable "ecs_container_definitions" {
  description = "Complete ECS container definitions as JSON array strings by family:revision. Required bindings are listed in containers/expected.json."
  type        = map(string)
  sensitive   = true
  nullable    = false
}

variable "pipeline_action_configuration" {
  description = "Additional action settings by pipeline/stage/action and field name. Existing settings take precedence."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key, required in {
      "Talliantapi-web-pipeline/Source/Source" = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
    } : alltrue([for field in required : try(var.pipeline_action_configuration[key][field] != null, false)])])
    error_message = "Supply all reviewed pipeline_action_configuration entries listed in docs/unresolved-inputs.csv."
  }
}

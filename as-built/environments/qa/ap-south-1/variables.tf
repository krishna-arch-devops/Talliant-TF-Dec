variable "adoption_approved" {
  description = "Leave false until this root is approved for adoption."
  type        = bool
  nullable    = false
  default     = false
}

variable "codebuild_environment_values" {
  description = "Build environment settings by project and variable name. Inject credential bindings through the approved secure channel."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key, required in {
      "talliant-qa-agent-build" = ["ENCRYPTION_KEY"]
    } : alltrue([for field in required : try(var.codebuild_environment_values[key][field] != null, false)])])
    error_message = "Supply all reviewed codebuild_environment_values entries listed in docs/unresolved-inputs.csv."
  }
}

variable "codebuild_buildspec" {
  description = "Buildspec path or approved inline definition by CodeBuild project. Use null only for a confirmed project default."
  type        = map(string)
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key in [
      "talliant-qa-TTS-build",
      "talliant-qa-agent-build",
      "talliant-qa-egress-build",
      "talliant-qa-interview-ui-build",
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

variable "lambda_artifacts" {
  description = "Local deployment ZIP paths by function name. Each archive must match its recorded SHA-256 digest."
  type        = map(string)
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key in [
      "start-stop-QA-services",
    ] : try(var.lambda_artifacts[key] != null, false)])
    error_message = "Supply all reviewed lambda_artifacts entries listed in docs/unresolved-inputs.csv."
  }
}

variable "pipeline_action_configuration" {
  description = "Additional action settings by pipeline/stage/action and field name. Existing settings take precedence."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key, required in {
      "talliant-qa-interview-agent-pipeline/Source/Source"                 = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-qa-interview-agent-pipeline/Approval-Gate/Manual-Approval" = ["CustomData"]
    } : alltrue([for field in required : try(var.pipeline_action_configuration[key][field] != null, false)])])
    error_message = "Supply all reviewed pipeline_action_configuration entries listed in docs/unresolved-inputs.csv."
  }
}

variable "ecs_environment" {
  description = "Environment settings by task family:revision and variable name. Supply through secure configuration."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for revision, names in local.ecs_environment_names : try(
      toset(keys(var.ecs_environment[revision])) == toset(names) &&
      alltrue([for name in names : var.ecs_environment[revision][name] != null]), false
    )])
    error_message = "Provide exactly the required environment bindings for each matched task revision."
  }
}

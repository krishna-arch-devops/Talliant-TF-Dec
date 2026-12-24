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
      "talliant-PROD-TTS-build",
      "talliant-PROD-egress-build",
      "talliant-PROD-interview-ui-build",
      "talliant-PROD-livekit-agent-build",
      "talliant-prod-chatbot",
      "talliantwebsite-prod",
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
      "PROD-auto-scale-OUT",
      "PROD-auto-scale-in",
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
      "PROD-auto-scale-OUT" = ["SERVICE_NAME", "API_URL", "CLUSTER_NAME", "KOKORO_MIN_TASKS", "SECRET_NAME", "AGENT_MIN_TASKS", "RECORDER_SERVICE", "LOOKAHEAD_MINUTES", "MIN_TASKS", "KOKORO_MAX_TASKS", "RECORDER_MIN_TASKS", "AGENT_INTERVIEWS_PER_TASK", "AGENT_MAX_TASKS", "KOKORO_INTERVIEWS_PER_TASK", "KOKORO_SERVICE", "RECORDER_INTERVIEWS_PER_TASK", "RECORDER_MAX_TASKS", "MAX_TASKS", "INTERVIEWS_PER_TASK", "TENANT_NAME", "AGENT_SERVICE"]
      "PROD-auto-scale-in"  = ["KOKORO_SERVICE", "CLUSTER_NAME", "RECORDER_WARM_STANDBY", "AGENT_WARM_STANDBY", "KOKORO_MIN_TASKS", "AGENT_MIN_TASKS", "RECORDER_SERVICE", "AGENT_SERVICE", "AWS_CLUSTER_REGION", "KOKORO_WARM_STANDBY", "RECORDER_MIN_TASKS"]
    } : alltrue([for field in required : try(var.lambda_environment[key][field] != null, false)])])
    error_message = "Supply all reviewed lambda_environment entries listed in docs/unresolved-inputs.csv."
  }
}

variable "pipeline_action_configuration" {
  description = "Additional action settings by pipeline/stage/action and field name. Existing settings take precedence."
  type        = map(map(string))
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key, required in {
      "talliant-prod-chatbot-pipeline/Source/Source"                         = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-prod-chatbot-pipeline/Build/Build"                           = ["ServiceRoleArnOverride"]
      "talliant-prod-interview-agent-pipeline/Source/Source"                 = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-prod-interview-agent-pipeline/Approval-Gate/Manual-Approval" = ["CustomData"]
      "talliant-web-prod-pipeline/Source/Source"                             = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-web-prod-pipeline/Build/Build"                               = ["BuildspecOverride", "ServiceRoleArnOverride"]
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

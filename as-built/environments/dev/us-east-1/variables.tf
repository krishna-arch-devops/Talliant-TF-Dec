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
      "talliant-calling-dev"      = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-candidate-dev"    = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-crons-dev"        = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-email-dev"        = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-exotel-dev"       = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-frontend-dev"     = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-interview-dev"    = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-job-profile-dev"  = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "GITHUB_USERNAME", "GITHUB_TOKEN"]
      "talliant-screening-dev"    = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-whatsapp-bot-dev" = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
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
      "talliant-calling-dev",
      "talliant-candidate-dev",
      "talliant-crons-dev",
      "talliant-dev-proctoring-build",
      "talliant-email-dev",
      "talliant-exotel-dev",
      "talliant-frontend-dev",
      "talliant-interview-dev",
      "talliant-job-profile-dev",
      "talliant-screening-dev",
      "talliant-whatsapp-bot-dev",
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
      "Talliant-process-resume-upload-by-hr-dev",
      "dev_calling_cron",
      "switch-talliant-interview-dev-taskdef",
      "talliant-firm-plan-usage-reset-dev",
      "talliant-firm-plan-usage-reset-scheduler-dev",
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
      "Talliant-process-resume-upload-by-hr-dev"     = ["API_KEY", "PROCESS_RESUME_ENDPOINT"]
      "dev_calling_cron"                             = ["AI_CALL_BASE_URL", "EMAIL_TEMPLATE", "MANUAL_INTERVIEW", "PHONE_CALLING_WITH_INTERVIEW", "PROFILE_BASE_URL", "TALLIANT_MONGO_URI", "PHONE_CALLING", "ATS_SCREEN_BASE_URL", "DEV_PROFILE_URL", "API_KEY", "ATS_SCREENING", "INTERVIEW", "MANUAL_ATS_SCREENING", "TENANTS", "MANUAL_PHONE_CALLING", "EMAIL_SEND_BASE_URL", "UPLOAD_RESUME"]
      "switch-talliant-interview-dev-taskdef"        = ["SERVICE", "CLUSTER"]
      "talliant-firm-plan-usage-reset-dev"           = ["MONGO_URI"]
      "talliant-firm-plan-usage-reset-scheduler-dev" = ["MONGO_URI", "AWS_ACCOUNT_ID", "LAMBDA_ARN_TO_INVOKE"]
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
      "calling-dev/Source/Source"                      = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "candidate-dev/Source/Source"                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "crons-dev/Source/Source"                        = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "email-dev/Source/Source"                        = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "exotel-dev/Source/Source"                       = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "frontend-dev/Source/Source"                     = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "interview-dev/Source/Source"                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "profile-dev/Source/Source"                      = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "screening-dev/Source/Source"                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-dev-proctoring-pipeline/Source/Source" = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "whatsapp-dev/Source/Source"                     = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
    } : alltrue([for field in required : try(var.pipeline_action_configuration[key][field] != null, false)])])
    error_message = "Supply all reviewed pipeline_action_configuration entries listed in docs/unresolved-inputs.csv."
  }
}

variable "scheduler_target_inputs" {
  description = "Target payload strings by schedule name. Use null only for a confirmed absent payload."
  type        = map(string)
  sensitive   = true
  nullable    = false
  validation {
    condition = alltrue([for key in [
      "dev_calling_cron_scheduler",
    ] : contains(keys(var.scheduler_target_inputs), key)])
    error_message = "Supply all reviewed scheduler_target_inputs entries listed in docs/unresolved-inputs.csv."
  }
}

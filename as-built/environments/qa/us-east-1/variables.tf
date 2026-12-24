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
      "talliant-automation-qa"    = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-calling-qa"       = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-candidate-qa"     = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-crons-qa"         = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-email-qa"         = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-exotel-qa"        = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-frontend-qa"      = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-interview-qa"     = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-job-profile-qa"   = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "GITHUB_USERNAME", "GITHUB_TOKEN"]
      "talliant-job-profile-test" = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "GITHUB_USERNAME", "GITHUB_TOKEN"]
      "talliant-screening-qa"     = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-whatsapp-bot-qa"  = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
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
      "talliant-automation-qa",
      "talliant-calling-qa",
      "talliant-candidate-qa",
      "talliant-crons-qa",
      "talliant-email-qa",
      "talliant-exotel-qa",
      "talliant-frontend-qa",
      "talliant-interview-qa",
      "talliant-job-profile-qa",
      "talliant-job-profile-test",
      "talliant-qa-proctoring-build",
      "talliant-screening-qa",
      "talliant-whatsapp-bot-qa",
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
      "Talliant-process-resume-upload-by-hr-qa",
      "qa_manual_interview",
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
      "Talliant-process-resume-upload-by-hr-qa" = ["API_KEY", "PROCESS_RESUME_ENDPOINT"]
      "qa_manual_interview"                     = ["API_KEY", "BACKEND_BASE_URL", "TALLIANT_MONGO_URI"]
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
      "calling-qa/Source/Source"                                      = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "calling-qa/Approval/Approval"                                  = ["NotificationArn"]
      "candidate-qa/Source/Source"                                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "candidate-qa/Approval/Approval"                                = ["NotificationArn"]
      "cron-qa/Source/Source"                                         = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "cron-qa/Approval/Approval"                                     = ["NotificationArn"]
      "email-qa/Source/Source"                                        = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "email-qa/Approval/Approval"                                    = ["NotificationArn"]
      "exotel-qa/Source/Source"                                       = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "exotel-qa/Approval/Approval"                                   = ["NotificationArn"]
      "frontend-qa/Source/Source"                                     = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "frontend-qa/Approval/Approval"                                 = ["NotificationArn"]
      "interview-qa/Source/Source"                                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "interview-qa/Approval/Approval"                                = ["NotificationArn"]
      "profile-qa/Source/Source"                                      = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "profile-qa/Approval/Appproval"                                 = ["NotificationArn"]
      "screening-qa/Source/Source"                                    = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "screening-qa/Approval/Approval"                                = ["NotificationArn"]
      "talliant-qa-proctoring-pipeline/Source/Source"                 = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-qa-proctoring-pipeline/Build/Build"                   = ["BatchEnabled"]
      "talliant-qa-proctoring-pipeline/Approval-Gate/Manual-Approval" = ["CustomData"]
      "whatsapp-qa/Source/Source"                                     = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "whatsapp-qa/Approval/Approval"                                 = ["NotificationArn"]
    } : alltrue([for field in required : try(var.pipeline_action_configuration[key][field] != null, false)])])
    error_message = "Supply all reviewed pipeline_action_configuration entries listed in docs/unresolved-inputs.csv."
  }
}

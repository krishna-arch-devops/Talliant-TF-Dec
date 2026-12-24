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
      "talliant-automation-prod" = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-calling"         = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-candidate"       = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-crons"           = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-email"           = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-exotel"          = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-frontend"        = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
      "talliant-interview"       = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-job-profile"     = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "GITHUB_USERNAME", "GITHUB_TOKEN"]
      "talliant-screening"       = ["DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN"]
      "talliant-whatsapp-bot"    = ["AWS_DEFAULT_REGION", "DOCKERHUB_USERNAME", "DOCKERHUB_TOKEN", "ACCOUNT_ID"]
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
      "talliant-automation-prod",
      "talliant-calling",
      "talliant-candidate",
      "talliant-crons",
      "talliant-email",
      "talliant-exotel",
      "talliant-frontend",
      "talliant-interview",
      "talliant-job-profile",
      "talliant-prod-proctoring-build",
      "talliant-screening",
      "talliant-whatsapp-bot",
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
      "Talliant-process-resume-upload-by-hr-prod",
      "talliant-PROD-manual-interview",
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
      "Talliant-process-resume-upload-by-hr-prod" = ["API_KEY", "PROCESS_RESUME_ENDPOINT"]
      "talliant-PROD-manual-interview"            = ["API_KEY", "BACKEND_BASE_URL", "TALLIANT_MONGO_URI"]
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
      "calling/Source/Source"                                           = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "calling/Approval/Approval"                                       = ["NotificationArn"]
      "candidate/Source/Source"                                         = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "candidate/Approval/Approval"                                     = ["NotificationArn"]
      "crons/Source/Source"                                             = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "crons/Approval-Prod/Approval"                                    = ["NotificationArn"]
      "email/Source/Source"                                             = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "email/Approval/Approval"                                         = ["NotificationArn"]
      "exotel/Source/Source"                                            = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "exotel/Approval/Approval"                                        = ["NotificationArn"]
      "frontend/Source/Source"                                          = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "frontend/Approval/Approval"                                      = ["NotificationArn"]
      "interview/Source/Source"                                         = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "interview/Approval/Approval"                                     = ["NotificationArn"]
      "profile/Source/Source"                                           = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "profile/Approval/Approval"                                       = ["NotificationArn"]
      "screening/Source/Source"                                         = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "screening/Approval/Approval"                                     = ["NotificationArn"]
      "talliant-prod-proctoring-pipeline/Source/Source"                 = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "talliant-prod-proctoring-pipeline/Approval-Gate/Manual-Approval" = ["CustomData"]
      "whatsapp/Source/Source"                                          = ["DetectChanges", "FullRepositoryId", "OutputArtifactFormat"]
      "whatsapp/Approval/Approval"                                      = ["NotificationArn"]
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

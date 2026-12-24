variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "codebuild_project" {
  description = "Build projects including source, runtime image, logging and secure environment bindings."
  type = map(object({
    name           = string
    service_role   = string
    source_version = optional(string)
    encryption_key = optional(string)
    build_timeout  = optional(number)
    queued_timeout = optional(number)
    tags           = optional(map(string))
    source = list(object({
      type      = string
      location  = optional(string)
      buildspec = optional(string)
    }))
    artifacts = list(object({
      type     = string
      location = optional(string)
    }))
    environment = list(object({
      type                        = string
      compute_type                = string
      image                       = string
      privileged_mode             = optional(bool)
      image_pull_credentials_type = optional(string)
      environment_variable = optional(list(object({
        name  = string
        type  = optional(string)
        value = string
      })), [])
    }))
    cache = optional(list(object({
      type = optional(string)
    })), [])
    logs_config = optional(list(object({
      cloudwatch_logs = optional(list(object({
        status = optional(string)
      })), [])
      s3_logs = optional(list(object({
        status              = optional(string)
        encryption_disabled = optional(bool)
      })), [])
    })), [])
  }))
  default   = {}
  nullable  = false
  sensitive = true
}

variable "codepipeline" {
  description = "Pipeline actions and triggers. Action configuration maps may include sensitive values."
  type = map(object({
    name           = string
    role_arn       = string
    pipeline_type  = optional(string)
    execution_mode = optional(string)
    artifact_store = list(object({
      type     = string
      location = string
    }))
    trigger = optional(list(object({
      provider_type      = string
      source_action_name = string
      branch_includes    = list(list(string))
    })), [])
    stage = list(object({
      name = string
      action = list(object({
        name             = string
        category         = string
        owner            = string
        provider         = string
        version          = string
        run_order        = optional(number)
        region           = optional(string)
        input_artifacts  = optional(list(string))
        output_artifacts = optional(list(string))
        namespace        = optional(string)
        configuration    = optional(map(string))
      }))
    }))
  }))
  default   = {}
  nullable  = false
  sensitive = true
}

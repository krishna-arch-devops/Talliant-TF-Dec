locals {
  secretsmanager_secret = {
    "talliant_ecs_qa" = {
      name        = "Talliant-ECS-QA"
      description = "Talliant-ECS-QA"
      tags        = { "codebuild:source" = "", "codebuild:source:provider" = "github", "codebuild:source:type" = "personal_access_token" }
    }
    "talliant_interview_qa_secrets" = {
      name = "talliant/interview-qa-secrets"
      tags = { "env" = "qa" }
    }
    "talliant_qa_livekit_agent" = {
      name        = "talliant/qa/livekit-agent"
      description = "QA Livekit Agent Secrets"
      tags        = {}
    }
    "talliant_qa_livekit_server" = {
      name        = "talliant/qa/livekit-server"
      description = "talliant-qa-livekit-server-task"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_recorder" = {
      name        = "talliant/qa/recorder"
      description = "recorder env var in SM"
      tags        = {}
    }
    "talliant_qa_ui" = {
      name        = "talliant/qa/ui"
      description = "QA ui env var to SM"
      tags        = {}
    }
    "interview_ui_dependency" = {
      name = "hr-automation/qa-ui/env-qa"
      tags = {}
    }
  }
}

module "qa_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

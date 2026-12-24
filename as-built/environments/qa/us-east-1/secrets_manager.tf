locals {
  secretsmanager_secret = {
    "talliant_qa_hr_automation_candidate" = {
      name        = "talliant/QA/hr-automation/candidate"
      description = "Hr_Automation/blob/candidate-qa/.env.qa --> .env.qa is updated into secrets manager. "
      tags        = { "env" = "qa" }
    }
    "talliant_qa_hr_automation_frontend" = {
      name        = "talliant/QA/hr-automation/frontend"
      description = "Hr_Automation/tree/qa --> Moving away from .env.qa to secrets manager. "
      tags        = {}
    }
    "talliant_qa_calling" = {
      name        = "talliant/qa/calling"
      description = "talliant-calling-task"
      tags        = {}
    }
    "talliant_qa_crons" = {
      name        = "talliant/qa/crons"
      description = "talliant-crons-task QA"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_email" = {
      name        = "talliant/qa/email"
      description = "talliant-email-task"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_exotel" = {
      name        = "talliant/qa/exotel"
      description = "exotel-calling-task"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_interview" = {
      name        = "talliant/qa/interview"
      description = "talliant-interview-task"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_interview_whatsappbot" = {
      name        = "talliant/qa/interview-whatsappbot"
      description = "talliant-whatsapp-bot-task QA "
      tags        = { "env" = "dev" }
    }
    "talliant_qa_proctoring" = {
      name        = "talliant/qa/proctoring"
      description = "Proctoring QA creds"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_profile" = {
      name        = "talliant/qa/profile"
      description = "talliant-profile-task QA "
      tags        = {}
    }
    "talliant_qa_screening" = {
      name        = "talliant/qa/screening"
      description = "talliant-screening-task"
      tags        = { "env" = "dev" }
    }
  }
}

module "qa_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

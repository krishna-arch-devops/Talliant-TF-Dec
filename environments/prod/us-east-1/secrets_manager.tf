locals {
  secretsmanager_secret = {
    "talliant_calling_prod_secrets" = {
      name        = "talliant/calling-prod-secrets"
      description = "calling service space prod"
      tags        = {}
    }
    "talliant_email_prod_secrets" = {
      name = "talliant/email-prod-secrets"
      tags = {}
    }
    "talliant_exotel_calling_prod" = {
      name = "talliant/exotel-calling-prod"
      tags = {}
    }
    "talliant_interview_prod_secrets" = {
      name        = "talliant/interview-prod-secrets"
      description = "interview module space prod"
      tags        = {}
    }
    "talliant_interview_whatsappbot_prod_secrets" = {
      name = "talliant/interview-whatsappbot-prod-secrets"
      tags = {}
    }
    "talliant_prod_hr_automation_candidate" = {
      name        = "talliant/prod/hr-automation/candidate"
      description = ".env.production is moved to secrets from env variables. "
      tags        = { "env" = "prod" }
    }
    "talliant_prod_hr_automation_frontend" = {
      name        = "talliant/prod/hr-automation/frontend"
      description = "Moving Hr_Automation/blob/prod/.env.production --> Secrets Manager"
      tags        = { "env" = "prod" }
    }
    "talliant_prod_proctoring" = {
      name = "talliant/prod/proctoring"
      tags = { "env" = "prod" }
    }
    "talliant_profile_prod_secrets" = {
      name        = "talliant/profile-prod-secrets"
      description = "profile service space prod"
      tags        = {}
    }
    "talliant_screening_prod_secrets" = {
      name        = "talliant/screening-prod-secrets"
      description = "ats screening space prod secrets"
      tags        = {}
    }
  }
}

module "prod_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

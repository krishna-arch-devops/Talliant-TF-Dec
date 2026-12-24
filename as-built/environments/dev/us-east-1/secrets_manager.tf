locals {
  secretsmanager_secret = {
    "talliant_calling_dev_secrets" = {
      name = "talliant/calling-dev-secrets"
    }
    "talliant_calling_develop_secrets" = {
      name        = "talliant/calling-develop-secrets"
      description = "calling service develop secrets"
      tags        = {}
    }
    "talliant_dev_firms_secrets" = {
      name        = "talliant/dev/firms-secrets"
      description = "Secret containing firm specific secret keys"
      tags        = {}
    }
    "talliant_dev_hr_automation_candidate" = {
      name        = "talliant/dev/hr-automation/candidate"
      description = "Hr_Automation/blob/candidate-dev/.env.development --> Moved to secrets manager. "
      tags        = {}
    }
    "talliant_dev_hr_automation_frontend" = {
      name        = "talliant/dev/hr-automation/frontend"
      description = "Hr_Automation/blob/dev/.env.development - Env files are moved to secrets. "
      tags        = { "env" = "dev" }
    }
    "talliant_dev_proctoring" = {
      name = "talliant/dev/proctoring"
      tags = { "env" = "dev" }
    }
    "talliant_email_dev_secrets" = {
      name = "talliant/email-dev-secrets"
    }
    "talliant_email_develop_secrets" = {
      name = "talliant/email-develop-secrets"
      tags = {}
    }
    "talliant_exotel_dev_secrets" = {
      name = "talliant/exotel-dev-secrets"
    }
    "talliant_exotel_develop_secrets" = {
      name        = "talliant/exotel-develop-secrets"
      description = "exotel service develop secrets"
      tags        = {}
    }
    "talliant_interview_dev_secrets" = {
      name = "talliant/interview-dev-secrets"
      tags = {}
    }
    "talliant_interview_develop_secrets" = {
      name        = "talliant/interview-develop-secrets"
      description = "interview develop  secrets"
      tags        = {}
    }
    "talliant_profile_dev_secrets" = {
      name = "talliant/profile-dev-secrets"
    }
    "talliant_profile_develop_secrets" = {
      name        = "talliant/profile-develop-secrets"
      description = "job profile service  develop secrets"
      tags        = {}
    }
    "talliant_screening_dev" = {
      name = "talliant/screening-dev"
      tags = {}
    }
    "talliant_screening_develop_secrets" = {
      name        = "talliant/screening-develop-secrets"
      description = "ats screening develop secrets"
      tags        = {}
    }
    "talliant_whatsapp_develop_secrets" = {
      name        = "talliant/whatsapp-develop-secrets"
      description = "whatsapp bot service develop"
      tags        = {}
    }
  }
}

module "dev_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

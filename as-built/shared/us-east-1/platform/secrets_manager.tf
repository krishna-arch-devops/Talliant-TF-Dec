locals {
  secretsmanager_secret = {
    "talliant_codepipeline" = {
      name = "talliant/Codepipeline"
    }
    "talliant_adminsecret" = {
      name = "talliant/adminsecret"
    }
    "talliant_dockerhub_credentials" = {
      name = "talliant/dockerhub-credentials"
    }
    "talliant_exotel_google_credentials" = {
      name = "talliant/exotel-google-credentials"
    }
    "talliant_interview_whatsappbot_secrets" = {
      name = "talliant/interview-whatsappbot-secrets"
    }
    "talliant_talliantkey" = {
      name = "talliant/talliantkey"
    }
  }
}

module "shared_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

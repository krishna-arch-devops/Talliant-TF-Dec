locals {
  secretsmanager_secret = {
    "talliant_dev_firm_slot_api_key" = {
      name        = "talliant/dev/firm-slot-api-key"
      description = "Lambda calling firm slot API for pulling info on # of interviews"
      tags        = { "env" = "dev" }
    }
    "talliant_dev_livekit_agent" = {
      name        = "talliant/dev/livekit-agent"
      description = "Moving env variables from livekit-agent-develop to secrets manager "
      tags        = {}
    }
    "talliant_dev_recorder" = {
      name        = "talliant/dev/recorder"
      description = "Dev env var in SM"
      tags        = {}
    }
    "talliant_dev_ui" = {
      name        = "talliant/dev/ui"
      description = "UI env variables are moved from env variables to secrets manager"
      tags        = {}
    }
  }
}

module "dev_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

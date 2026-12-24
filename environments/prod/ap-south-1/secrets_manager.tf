locals {
  secretsmanager_secret = {
    "talliant_prod_firm_slot_api_key" = {
      name = "talliant/PROD/firm-slot-api-key"
      tags = { "env" = "prod" }
    }
    "talliant_prod_agent" = {
      name        = "talliant/prod/agent"
      description = "talliant-PROD-livekit-agent-task secrets"
      tags        = { "env" = "prod" }
    }
    "talliant_prod_chatbot" = {
      name = "talliant/prod/chatbot"
      tags = {}
    }
    "talliant_prod_egress" = {
      name        = "talliant/prod/egress"
      description = "Egress mumbai secrets"
      tags        = { "env" = "prod" }
    }
    "talliant_prod_livekit_server" = {
      name        = "talliant/prod/livekit-server"
      description = "talliant-PROD-livekit-server-task"
      tags        = { "env" = "prod" }
    }
    "talliant_prod_ui" = {
      name        = "talliant/prod/ui"
      description = "talliant-PROD-interview-ui-task secrets"
      tags        = { "env" = "prod" }
    }
  }
}

module "prod_secrets_manager" {
  source                = "../../../modules/secrets_manager"
  adoption_approved     = var.adoption_approved
  secretsmanager_secret = local.secretsmanager_secret
}

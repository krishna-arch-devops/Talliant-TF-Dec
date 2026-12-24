locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_prod_tts_build" = {
      name              = "/aws/codebuild/talliant-PROD-TTS-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_prod_egress_build" = {
      name              = "/aws/codebuild/talliant-PROD-egress-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_prod_interview_ui_build" = {
      name              = "/aws/codebuild/talliant-PROD-interview-ui-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_prod_livekit_agent_build" = {
      name              = "/aws/codebuild/talliant-PROD-livekit-agent-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_prod_chatbot" = {
      name              = "/aws/codebuild/talliant-prod-chatbot"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliantwebsite_prod" = {
      name              = "/aws/codebuild/talliantwebsite-prod"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_ecs_containerinsights_talliant_prod_ecs_cluster_performance" = {
      name              = "/aws/ecs/containerinsights/talliant-PROD-ecs-cluster/performance"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliantweb_prod_task" = {
      name              = "/ecs/Talliantweb-Prod-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_interview_recorder_egress_task" = {
      name              = "/ecs/talliant-PROD-interview-recorder-egress-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_interview_ui_task" = {
      name              = "/ecs/talliant-PROD-interview-ui-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_livekit_agent_task" = {
      name              = "/ecs/talliant-PROD-livekit-agent-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_livekit_agent_task_service" = {
      name              = "/ecs/talliant-PROD-livekit-agent-task-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_livekit_server_task" = {
      name              = "/ecs/talliant-PROD-livekit-server-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_livekit_server_task_service" = {
      name              = "/ecs/talliant-PROD-livekit-server-task-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_redis" = {
      name              = "/ecs/talliant-PROD-redis"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_redis_service" = {
      name              = "/ecs/talliant-PROD-redis-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_kokoro_tts_prod" = {
      name              = "/ecs/talliant-kokoro-tts-prod"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_kokoro_tts_prod_service" = {
      name              = "/ecs/talliant-kokoro-tts-prod-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_chatbot" = {
      name              = "/ecs/talliant-prod-chatbot"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_chatbot_service" = {
      name              = "/ecs/talliant-prod-chatbot-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_interview_recorder_egress_service" = {
      name              = "/ecs/talliant-prod-interview-recorder-egress-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
  }
}

module "prod_monitoring" {
  source               = "../../../modules/monitoring"
  adoption_approved    = var.adoption_approved
  cloudwatch_log_group = local.cloudwatch_log_group
}

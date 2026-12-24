locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_qa_tts_build" = {
      name              = "/aws/codebuild/talliant-qa-TTS-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_agent_build" = {
      name              = "/aws/codebuild/talliant-qa-agent-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_egress_build" = {
      name              = "/aws/codebuild/talliant-qa-egress-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_interview_agent_build" = {
      name              = "/aws/codebuild/talliant-qa-interview-agent-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_interview_ui_build" = {
      name              = "/aws/codebuild/talliant-qa-interview-ui-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_livekit_agent0build" = {
      name              = "/aws/codebuild/talliant-qa-livekit-agent0build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_ecs_containerinsights_talliant_qa_ecs_cluster_performance" = {
      name              = "/aws/ecs/containerinsights/talliant-qa-ecs-cluster/performance"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_ecs_talliant_qa_redis" = {
      name              = "/aws/ecs/talliant-qa-redis"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_kokoro_tts_qa_service" = {
      name              = "/ecs/talliant-kokoro-tts-qa-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_agent2" = {
      name              = "/ecs/talliant-qa-agent2"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_agent" = {
      name              = "/ecs/talliant-qa-interview-agent"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_agent_actual" = {
      name              = "/ecs/talliant-qa-interview-agent-actual"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_agent_service" = {
      name              = "/ecs/talliant-qa-interview-agent-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_recorder_egress" = {
      name              = "/ecs/talliant-qa-interview-recorder-egress"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_recorder_egress_service" = {
      name              = "/ecs/talliant-qa-interview-recorder-egress-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_ui" = {
      name              = "/ecs/talliant-qa-interview-ui"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_agent" = {
      name              = "/ecs/talliant-qa-livekit-agent"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_agent_service" = {
      name              = "/ecs/talliant-qa-livekit-agent-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_agent_task" = {
      name              = "/ecs/talliant-qa-livekit-agent-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_agent_task_service" = {
      name              = "/ecs/talliant-qa-livekit-agent-task-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_server" = {
      name              = "/ecs/talliant-qa-livekit-server"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_livekit_server_task" = {
      name              = "/ecs/talliant-qa-livekit-server-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_redis" = {
      name              = "/ecs/talliant-qa-redis"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_redis_service" = {
      name              = "/ecs/talliant-qa-redis-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_qa_interview_agent_3bc92435" = {
      name              = "/ecs/talliant-qa/interview-agent"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
  }

}

module "qa_monitoring" {
  source               = "../../../modules/monitoring"
  adoption_approved    = var.adoption_approved
  cloudwatch_log_group = local.cloudwatch_log_group
}

locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_automation_qa" = {
      name              = "/aws/codebuild/talliant-automation-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_calling_qa" = {
      name              = "/aws/codebuild/talliant-calling-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_candidate_qa" = {
      name              = "/aws/codebuild/talliant-candidate-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_crons_qa" = {
      name              = "/aws/codebuild/talliant-crons-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_email_qa" = {
      name              = "/aws/codebuild/talliant-email-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_exotel_qa" = {
      name              = "/aws/codebuild/talliant-exotel-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_frontend_qa" = {
      name              = "/aws/codebuild/talliant-frontend-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_interview_qa" = {
      name              = "/aws/codebuild/talliant-interview-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_job_profile_qa" = {
      name              = "/aws/codebuild/talliant-job-profile-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_job_profile_test" = {
      name              = "/aws/codebuild/talliant-job-profile-test"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_qa_proctoring_build" = {
      name              = "/aws/codebuild/talliant-qa-proctoring-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_screening_qa" = {
      name              = "/aws/codebuild/talliant-screening-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_whatsapp_bot_qa" = {
      name              = "/aws/codebuild/talliant-whatsapp-bot-qa"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_ecs_containerinsights_talliantqa_ecs_cluster_performance" = {
      name              = "/aws/ecs/containerinsights/talliantqa-ecs-cluster/performance"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_hr_qa_task" = {
      name              = "/ecs/talliant-hr-QA-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_qa_proctoring" = {
      name              = "/ecs/talliant-qa-proctoring"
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
    "ecs_talliant_qa_redis_service_new" = {
      name              = "/ecs/talliant-qa-redis-service-new"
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

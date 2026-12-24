locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_automation_prod" = {
      name              = "/aws/codebuild/talliant-automation-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_prod_proctoring_build" = {
      name              = "/aws/codebuild/talliant-prod-proctoring-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_talliant_process_resume_upload_by_hr_prod" = {
      name              = "/aws/lambda/Talliant-process-resume-upload-by-hr-prod"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_talliant_prod_manual_interview" = {
      name              = "/aws/lambda/talliant-PROD-manual-interview"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_prod_proctoring" = {
      name              = "/ecs/talliant-PROD-proctoring"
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
    "ecs_talliant_calling_prod" = {
      name              = "/ecs/talliant-calling-prod"
      retention_in_days = 90
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_candidate_portal_prod" = {
      name              = "/ecs/talliant-candidate-portal-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_crons_service_prod" = {
      name              = "/ecs/talliant-crons-service-prod"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_email_task_prod" = {
      name              = "/ecs/talliant-email-task-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_hr_task_prod" = {
      name              = "/ecs/talliant-hr-task-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_interview_task_prod" = {
      name              = "/ecs/talliant-interview-task-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_profile_task_prod" = {
      name              = "/ecs/talliant-profile-task-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_profile_task_prod_service" = {
      name              = "/ecs/talliant-profile-task-prod-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_screening_task_prod" = {
      name              = "/ecs/talliant-screening-task-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_whatsapp_bot_prod" = {
      name              = "/ecs/talliant-whatsapp-bot-prod"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
  }
}

module "prod_monitoring" {
  source               = "../../../modules/monitoring"
  adoption_approved    = var.adoption_approved
  cloudwatch_log_group = local.cloudwatch_log_group
}

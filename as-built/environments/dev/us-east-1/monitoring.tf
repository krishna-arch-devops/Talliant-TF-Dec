locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_automation_dev" = {
      name              = "/aws/codebuild/talliant-automation-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_calling_dev" = {
      name              = "/aws/codebuild/talliant-calling-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_candidate_dev" = {
      name              = "/aws/codebuild/talliant-candidate-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_crons_dev" = {
      name              = "/aws/codebuild/talliant-crons-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_proctoring_build" = {
      name              = "/aws/codebuild/talliant-dev-proctoring-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_email_dev" = {
      name              = "/aws/codebuild/talliant-email-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_exotel_dev" = {
      name              = "/aws/codebuild/talliant-exotel-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_frontend_dev" = {
      name              = "/aws/codebuild/talliant-frontend-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_interview_dev" = {
      name              = "/aws/codebuild/talliant-interview-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_job_profile_dev" = {
      name              = "/aws/codebuild/talliant-job-profile-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_screening_dev" = {
      name              = "/aws/codebuild/talliant-screening-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_whatsapp_bot_dev" = {
      name              = "/aws/codebuild/talliant-whatsapp-bot-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_talliant_process_resume_upload_by_hr_dev" = {
      name              = "/aws/lambda/Talliant-process-resume-upload-by-hr-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_switch_talliant_interview_dev_taskdef" = {
      name              = "/aws/lambda/switch-talliant-interview-dev-taskdef"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_talliant_firm_plan_usage_reset_dev" = {
      name              = "/aws/lambda/talliant-firm-plan-usage-reset-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_lambda_talliant_firm_plan_usage_reset_scheduler_dev" = {
      name              = "/aws/lambda/talliant-firm-plan-usage-reset-scheduler-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_calling_dev" = {
      name              = "/ecs/talliant-calling-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_candidate_portal_dev" = {
      name              = "/ecs/talliant-candidate-portal-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_crons_service_dev" = {
      name              = "/ecs/talliant-crons-service-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_dev_proctoring" = {
      name              = "/ecs/talliant-dev-proctoring"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_email_task_dev" = {
      name              = "/ecs/talliant-email-task-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_hr_dev_task" = {
      name              = "/ecs/talliant-hr-dev-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_hr_task_dev" = {
      name              = "/ecs/talliant-hr-task-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_interview_task_dev" = {
      name              = "/ecs/talliant-interview-task-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_profile_service_develop" = {
      name              = "/ecs/talliant-profile-service-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_profile_task_dev" = {
      name              = "/ecs/talliant-profile-task-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_screening_task_dev" = {
      name              = "/ecs/talliant-screening-task-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_whatsapp_bot_dev" = {
      name              = "/ecs/talliant-whatsapp-bot-dev"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
  }
}

module "dev_monitoring" {
  source               = "../../../modules/monitoring"
  adoption_approved    = var.adoption_approved
  cloudwatch_log_group = local.cloudwatch_log_group
}

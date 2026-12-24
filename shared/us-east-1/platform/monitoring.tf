locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliant_calling" = {
      name              = "/aws/codebuild/talliant-calling"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_candidate" = {
      name              = "/aws/codebuild/talliant-candidate"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_crons" = {
      name              = "/aws/codebuild/talliant-crons"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_email" = {
      name              = "/aws/codebuild/talliant-email"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_exotel" = {
      name              = "/aws/codebuild/talliant-exotel"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_frontend" = {
      name              = "/aws/codebuild/talliant-frontend"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_interview" = {
      name              = "/aws/codebuild/talliant-interview"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_job_profile" = {
      name              = "/aws/codebuild/talliant-job-profile"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_screening" = {
      name              = "/aws/codebuild/talliant-screening"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_codebuild_talliant_whatsapp_bot" = {
      name              = "/aws/codebuild/talliant-whatsapp-bot"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_calling_task" = {
      name              = "/ecs/talliant-calling-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_candidate_portal" = {
      name              = "/ecs/talliant-candidate-portal"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_crons_service" = {
      name              = "/ecs/talliant-crons-service"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_email_task" = {
      name              = "/ecs/talliant-email-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_interview_task" = {
      name              = "/ecs/talliant-interview-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_profile_task" = {
      name              = "/ecs/talliant-profile-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_profile_v2" = {
      name              = "/ecs/talliant-profile-v2"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_screening_task" = {
      name              = "/ecs/talliant-screening-task"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliant_whatsapp_bot" = {
      name              = "/ecs/talliant-whatsapp-bot"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
  }
}

module "shared_monitoring" {
  source               = "../../../modules/monitoring"
  adoption_approved    = var.adoption_approved
  cloudwatch_log_group = local.cloudwatch_log_group
}

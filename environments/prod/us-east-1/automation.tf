locals {
  lambda_function = {
    "talliant_process_resume_upload_by_hr_prod" = {
      function_name    = "Talliant-process-resume-upload-by-hr-prod"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/Talliant-process-resume-upload-by-hr-dev-role-hh6bk805"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/prod/us-east-1"]["talliant_process_resume_upload_by_hr_prod"]
      timeout          = 60
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:336392948345:layer:AWSSDKPandas-Python313:5"]
      filename         = var.lambda_artifacts["Talliant-process-resume-upload-by-hr-prod"]
      source_code_hash = "Na60d9ITOMPDSJWpeoiUgODnOjylzMS/4m3+BO5Y554="
      tracing_config = [
        {
          mode = "PassThrough"
        },
      ]
      ephemeral_storage = [
        {
          size = 512
        },
      ]
      environment = [
        {
          variables = var.lambda_environment["Talliant-process-resume-upload-by-hr-prod"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/Talliant-process-resume-upload-by-hr-prod"
        },
      ]
    }
    "talliant_prod_manual_interview" = {
      function_name    = "talliant-PROD-manual-interview"
      role             = "arn:aws:iam::${local.aws_account_id}:role/talliant-PROD-manual-interview-role"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/prod/us-east-1"]["talliant_prod_manual_interview"]
      timeout          = 360
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:${local.aws_account_id}:layer:dev-calling-cron-layer:1"]
      filename         = var.lambda_artifacts["talliant-PROD-manual-interview"]
      source_code_hash = "de18Vs6Fqu2LaKkuaovI4v1l8DMfg9sz9CjsJ7oMirg="
      vpc_config = [
        {
          subnet_ids                  = [module.prod_networking.subnet_ids["talliantprod_private_0"], module.prod_networking.subnet_ids["talliantprod_private_1"]]
          security_group_ids          = [module.prod_security_groups.security_group_ids["talliantprod_ecs_sg"], module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          ipv6_allowed_for_dual_stack = false
        },
      ]
      tracing_config = [
        {
          mode = "PassThrough"
        },
      ]
      ephemeral_storage = [
        {
          size = 512
        },
      ]
      environment = [
        {
          variables = var.lambda_environment["talliant-PROD-manual-interview"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/talliant-PROD-manual-interview"
        },
      ]
    }
  }

  scheduler_schedule = {
    "talliant_prod_manual_interview" = {
      name                         = "talliant-PROD-manual-interview"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "rate(3 minutes)"
      schedule_expression_timezone = "Asia/Calcutta"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "talliant_prod_manual_interview"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_PROD"
          input        = null
          retry_policy = [
            {
              maximum_event_age_in_seconds = 86400
              maximum_retry_attempts       = 0
            },
          ]
        },
      ]
    }
  }
}

module "prod_automation" {
  source             = "../../../modules/automation"
  adoption_approved  = var.adoption_approved
  lambda_function    = local.lambda_function
  scheduler_schedule = local.scheduler_schedule
}

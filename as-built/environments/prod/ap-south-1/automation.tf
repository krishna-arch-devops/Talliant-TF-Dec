locals {
  lambda_function = {
    "prod_auto_scale_out" = {
      function_name    = "PROD-auto-scale-OUT"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/PROD-auto-scale-OUT-role-4sk9w3je"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/prod/ap-south-1"]["prod_auto_scale_out"]
      timeout          = 30
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["PROD-auto-scale-OUT"]
      source_code_hash = "lEYwMZOJ6kFB+v12gFP7qXQQRmeuHyTGj6V+IGOYGw0="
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
          variables = var.lambda_environment["PROD-auto-scale-OUT"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/PROD-auto-scale-OUT"
        },
      ]
    }
    "prod_auto_scale_in" = {
      function_name    = "PROD-auto-scale-in"
      role             = "arn:aws:iam::${local.aws_account_id}:role/PROD-auto-scale-in-role-69axkl9f"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/prod/ap-south-1"]["prod_auto_scale_in"]
      timeout          = 60
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["PROD-auto-scale-in"]
      source_code_hash = "KYLo515N2Pr3MRor0om1hs1Gg1XzH9KIH3UwBtHE1mo="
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
          variables = var.lambda_environment["PROD-auto-scale-in"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/PROD-auto-scale-in"
        },
      ]
    }
  }

  scheduler_schedule = {
    "prod_auto_scale_out" = {
      name                         = "PROD-auto-scale-OUT"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(50 * * * ? *)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-05-23T01:50:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "prod_auto_scale_out"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_878d814090"
          input        = "{}"
          retry_policy = [
            {
              maximum_event_age_in_seconds = 86400
              maximum_retry_attempts       = 0
            },
          ]
        },
      ]
    }
    "prod_auto_scale_in" = {
      name                         = "PROD-auto-scale-in"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(45 * * * ? *)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-05-23T01:45:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "prod_auto_scale_in"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_097939aab0"
          input        = "{}"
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

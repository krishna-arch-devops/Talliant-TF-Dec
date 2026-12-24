locals {
  lambda_function = {
    "dev_auto_scale_in" = {
      function_name    = "dev-auto-scale-in"
      role             = "arn:aws:iam::${local.aws_account_id}:role/dev-auto-scale-in-role-yymykzsr"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/ap-south-1"]["dev_auto_scale_in"]
      timeout          = 3
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["dev-auto-scale-in"]
      source_code_hash = "AOAPZGScGSoGaICExaVcpWNz1NusNmFK+xJhk4MCPh4="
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
          variables = var.lambda_environment["dev-auto-scale-in"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/dev-auto-scale-in"
        },
      ]
    }
    "dev_interview_capacity_scaler" = {
      function_name    = "dev-interview-capacity-scaler"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/dev-interview-capacity-scaler-role-8cqu5sxn"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/ap-south-1"]["dev_interview_capacity_scaler"]
      timeout          = 30
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["dev-interview-capacity-scaler"]
      source_code_hash = "mCm91ueiOzNQr5CKhDXNzhFI5tRqeZVdoiqVfY/IYCA="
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
          variables = var.lambda_environment["dev-interview-capacity-scaler"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/dev-interview-capacity-scaler"
        },
      ]
    }
    "start_stop_dev_services" = {
      function_name    = "start-stop-DEV-services"
      role             = "arn:aws:iam::${local.aws_account_id}:role/lambda-ecs-service-control-role"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/ap-south-1"]["start_stop_dev_services"]
      timeout          = 60
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["start-stop-DEV-services"]
      source_code_hash = "Y0aM8sQ9fmyHYBzFpU+BOl9VDjFTnmlEwX/ZyVVdsyY="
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
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/start-stop-DEV-services"
        },
      ]
    }
  }

  scheduler_schedule = {
    "dev_auto_scale_in" = {
      name                         = "dev-auto-scale-in"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(40 * * * ? *)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-06-03T18:40:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "dev_auto_scale_in"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_f8dc9be5ad"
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
    "dev_interview_capacity_scaler_schedule" = {
      name                         = "dev-interview-capacity-scaler-schedule"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(58 * * * ? *)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-05-22T20:56:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "dev_interview_capacity_scaler"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_037fd68ebb"
          input        = "{\n    \"source\": \"eventbridge-scheduler\",\n    \"action\": \"scale_interview_capacity\"\n}"
          retry_policy = [
            {
              maximum_event_age_in_seconds = 600
              maximum_retry_attempts       = 2
            },
          ]
        },
      ]
    }
    "start_dev_services_9_55am" = {
      name                         = "start-dev-services-9.55am"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(55 9 ? * MON-FRI *)"
      schedule_expression_timezone = "Asia/Calcutta"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "start_stop_dev_services"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_7ee24810cc"
          input        = "{\n    \"action\": \"start\"\n}"
          retry_policy = [
            {
              maximum_event_age_in_seconds = 86400
              maximum_retry_attempts       = 0
            },
          ]
        },
      ]
    }
    "stop_dev_services_10pm" = {
      name                         = "stop-dev-services-10pm"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(0 22 ? * MON-FRI *)"
      schedule_expression_timezone = "Asia/Calcutta"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "start_stop_dev_services"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_23789f48a6"
          input        = "{\n    \"action\": \"stop\"\n}"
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

module "dev_automation" {
  source             = "../../../modules/automation"
  adoption_approved  = var.adoption_approved
  lambda_function    = local.lambda_function
  scheduler_schedule = local.scheduler_schedule
}

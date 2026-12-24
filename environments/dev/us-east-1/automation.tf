locals {
  lambda_function = {
    "talliant_process_resume_upload_by_hr_dev" = {
      function_name    = "Talliant-process-resume-upload-by-hr-dev"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/Talliant-process-resume-upload-by-hr-dev-role-hh6bk805"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/us-east-1"]["talliant_process_resume_upload_by_hr_dev"]
      timeout          = 90
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:336392948345:layer:AWSSDKPandas-Python313:4"]
      filename         = var.lambda_artifacts["Talliant-process-resume-upload-by-hr-dev"]
      source_code_hash = "7Z7bHGGMxzDm26/9hTKGIpWvm9wZ5PrHygm2hK35mQ0="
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
          variables = var.lambda_environment["Talliant-process-resume-upload-by-hr-dev"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/Talliant-process-resume-upload-by-hr-dev"
        },
      ]
    }
    "dev_calling_cron" = {
      function_name    = "dev_calling_cron"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/dev_calling_cron-role-xmbykxkn"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/us-east-1"]["dev_calling_cron"]
      timeout          = 110
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:${local.aws_account_id}:layer:calling_cron_layer:1"]
      filename         = var.lambda_artifacts["dev_calling_cron"]
      source_code_hash = "iwyIEJ4JXsDlsg35Hroi887y821m6A5ht/wWDcpYoqo="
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
          variables = var.lambda_environment["dev_calling_cron"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/dev_calling_cron"
        },
      ]
    }
    "switch_talliant_interview_dev_taskdef" = {
      function_name    = "switch-talliant-interview-dev-taskdef"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/switch-talliant-interview-dev-taskdef-role-espft80b"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/us-east-1"]["switch_talliant_interview_dev_taskdef"]
      timeout          = 3
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["switch-talliant-interview-dev-taskdef"]
      source_code_hash = "Y4nMQkl7lXoN9jHKt+L2zCfbPhu1s3UpyI68EdRhNF8="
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
          variables = var.lambda_environment["switch-talliant-interview-dev-taskdef"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/switch-talliant-interview-dev-taskdef"
        },
      ]
    }
    "talliant_firm_plan_usage_reset_dev" = {
      function_name    = "talliant-firm-plan-usage-reset-dev"
      role             = "arn:aws:iam::${local.aws_account_id}:role/talliantfirmsplanusage"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/us-east-1"]["talliant_firm_plan_usage_reset_dev"]
      timeout          = 63
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["talliant-firm-plan-usage-reset-dev"]
      source_code_hash = "LubrsMpVFXiw3a/p3jvabRACKu+3HsHU5HdLVQKSTb8="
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
          variables = var.lambda_environment["talliant-firm-plan-usage-reset-dev"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/talliant-firm-plan-usage-reset-dev"
        },
      ]
    }
    "talliant_firm_plan_usage_reset_scheduler_dev" = {
      function_name    = "talliant-firm-plan-usage-reset-scheduler-dev"
      role             = "arn:aws:iam::${local.aws_account_id}:role/talliantfirmsplanusage"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/dev/us-east-1"]["talliant_firm_plan_usage_reset_scheduler_dev"]
      timeout          = 63
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["talliant-firm-plan-usage-reset-scheduler-dev"]
      source_code_hash = "90Cb3ACoOeXyOxfn4yqEqibMhkleS9irQ2kO0LgpJYU="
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
          variables = var.lambda_environment["talliant-firm-plan-usage-reset-scheduler-dev"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/talliant-firm-plan-usage-reset-scheduler-dev"
        },
      ]
    }
  }

  scheduler_schedule = {
    "talliant_firms_plan_reset_rule_dev" = {
      name                         = "Talliant-firms-plan-reset-rule-dev"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "cron(0 0 * * ? *)"
      schedule_expression_timezone = "UTC"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "talliant_firm_plan_usage_reset_scheduler_dev"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/talliant-frimrmplan-schduler"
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
    "dev_calling_cron_event_bridge" = {
      name                         = "dev_calling_cron_event_bridge"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "rate(2 minutes)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-06-01T17:50:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "dev_calling_cron"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_f8dc9be5ad"
          input        = null
          retry_policy = [
            {
              maximum_event_age_in_seconds = 900
              maximum_retry_attempts       = 3
            },
          ]
        },
      ]
    }
    "dev_calling_cron_scheduler" = {
      name                         = "dev_calling_cron_scheduler"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "rate(2 minutes)"
      schedule_expression_timezone = "Asia/Calcutta"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "dev_calling_cron"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_f23410421e"
          input        = var.scheduler_target_inputs["dev_calling_cron_scheduler"]
          retry_policy = [
            {
              maximum_event_age_in_seconds = 86400
              maximum_retry_attempts       = 0
            },
          ]
        },
      ]
    }
    "dev_manual_interview" = {
      name                         = "dev_manual_interview"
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
          arn      = "arn:aws:lambda:us-east-1:${local.aws_account_id}:function:manual_interview_lamda"
          role_arn = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_d8bb689622"
          input    = null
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

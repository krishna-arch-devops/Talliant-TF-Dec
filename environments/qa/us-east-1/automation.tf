locals {
  lambda_function = {
    "talliant_process_resume_upload_by_hr_qa" = {
      function_name    = "Talliant-process-resume-upload-by-hr-qa"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/Talliant-process-resume-upload-by-hr-prod-role-j9icfn09"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/qa/us-east-1"]["talliant_process_resume_upload_by_hr_qa"]
      timeout          = 63
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:336392948345:layer:AWSSDKPandas-Python313:5"]
      filename         = var.lambda_artifacts["Talliant-process-resume-upload-by-hr-qa"]
      source_code_hash = "Q16aA3NfWa2v1pjkzhRUQrMK+lBiV9E3q4Nor9Tjm48="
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
          variables = var.lambda_environment["Talliant-process-resume-upload-by-hr-qa"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/Talliant-process-resume-upload-by-hr-qa"
        },
      ]
    }
    "qa_manual_interview" = {
      function_name    = "qa_manual_interview"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/qa_manual_interview-role-m16u5xoo"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/qa/us-east-1"]["qa_manual_interview"]
      timeout          = 180
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:${local.aws_account_id}:layer:dev-calling-cron-layer:1"]
      filename         = var.lambda_artifacts["qa_manual_interview"]
      source_code_hash = "Hgu5rHkpkYsE1UXaXWXartGaPjHwzA3CXb89QAq8h4Y="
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
          variables = var.lambda_environment["qa_manual_interview"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/qa_manual_interview"
        },
      ]
    }
  }

  scheduler_schedule = {
    "qa_manual_interview" = {
      name                         = "qa_manual_interview"
      group_name                   = "default"
      state                        = "ENABLED"
      schedule_expression          = "rate(3 minutes)"
      schedule_expression_timezone = "Asia/Calcutta"
      start_date                   = "2026-07-21T19:27:00+05:30"
      action_after_completion      = "NONE"
      flexible_time_window = [
        {
          mode = "OFF"
        },
      ]
      target = [
        {
          function_key = "qa_manual_interview"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_d8bb689622"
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

module "qa_automation" {
  source             = "../../../modules/automation"
  adoption_approved  = var.adoption_approved
  lambda_function    = local.lambda_function
  scheduler_schedule = local.scheduler_schedule
}

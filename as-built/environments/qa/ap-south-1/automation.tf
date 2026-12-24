locals {
  lambda_function = {
    "start_stop_qa_services" = {
      function_name    = "start-stop-QA-services"
      role             = "arn:aws:iam::${local.aws_account_id}:role/lambda-ecs-service-control-role"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["environments/qa/ap-south-1"]["start_stop_qa_services"]
      timeout          = 60
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      filename         = var.lambda_artifacts["start-stop-QA-services"]
      source_code_hash = "pq3anmhvSGrnORkx3EXR3mjdNP1N1kjOZlaI95KubW4="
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
          log_group  = "/aws/lambda/start-stop-QA-services"
        },
      ]
    }
  }

  scheduler_schedule = {
    "stop_qa_services_10pm" = {
      name                         = "stop-QA-services-10pm"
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
          function_key = "start_stop_qa_services"
          role_arn     = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Scheduler_LAMBDA_ebd3b4eded"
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

module "qa_automation" {
  source             = "../../../modules/automation"
  adoption_approved  = var.adoption_approved
  lambda_function    = local.lambda_function
  scheduler_schedule = local.scheduler_schedule
}

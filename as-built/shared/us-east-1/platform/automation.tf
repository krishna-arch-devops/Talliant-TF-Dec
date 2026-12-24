locals {
  cloudwatch_event_target = {
    "ecs_service_events_to_sns_id7a0f3622_c6b1_4022_b003_19126530a2db" = {
      rule_key       = "ecs_service_events_to_sns"
      target_id      = "Id7a0f3622-c6b1-4022-b003-19126530a2db"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_690432928"
      arn            = module.shared_integration.topic_arns["ecs_scaling_alerts_topic"]
      event_bus_name = "default"
    }
  }
  cloudwatch_event_rule = {
    "ecs_service_events_to_sns" = {
      name           = "ecs-service-events-to-sns"
      description    = ""
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.ecs\"],\"detail-type\":[\"ECS Service Action\"],\"detail\":{\"eventName\":[\"SERVICE_STEADY_STATE\"]}}"
      state          = "ENABLED"
    }
  }
  lambda_function = {
    "manual_interview_lamda" = {
      function_name    = "manual_interview_lamda"
      role             = "arn:aws:iam::${local.aws_account_id}:role/service-role/manual_interview_lamda-role-wzapsc9k"
      handler          = "lambda_function.lambda_handler"
      runtime          = local.platform_versions.lambda["shared/us-east-1/platform"]["manual_interview_lamda"]
      timeout          = 180
      memory_size      = 128
      architectures    = ["x86_64"]
      package_type     = "Zip"
      layers           = ["arn:aws:lambda:us-east-1:${local.aws_account_id}:layer:dev-calling-cron-layer:1"]
      filename         = var.lambda_artifacts["manual_interview_lamda"]
      source_code_hash = "FriRmouhCchsXoqIJcOV4M5w6QzCFz0OLxc+dlrCtuo="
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
          variables = var.lambda_environment["manual_interview_lamda"]
        },
      ]
      logging_config = [
        {
          log_format = "Text"
          log_group  = "/aws/lambda/manual_interview_lamda"
        },
      ]
    }
  }
}

module "shared_automation" {
  source                  = "../../../modules/automation"
  adoption_approved       = var.adoption_approved
  lambda_function         = local.lambda_function
  cloudwatch_event_rule   = local.cloudwatch_event_rule
  cloudwatch_event_target = local.cloudwatch_event_target
}

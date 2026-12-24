locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliantweb_dev" = {
      name              = "/aws/codebuild/Talliantweb-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_tts_build" = {
      name              = "/aws/codebuild/talliant-dev-TTS-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_agent_build" = {
      name              = "/aws/codebuild/talliant-dev-agent-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_egress_build" = {
      name              = "/aws/codebuild/talliant-dev-egress-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_interview_ui_build" = {
      name              = "/aws/codebuild/talliant-dev-interview-ui-build"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_codebuild_talliant_dev_web" = {
      name              = "/aws/codebuild/talliant-dev-web"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_ecs_containerinsights_livekit_interview_develop_performance" = {
      name              = "/aws/ecs/containerinsights/livekit-interview-develop/performance"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "ecs_talliantweb_dev_task" = {
      name              = "/ecs/Talliantweb-dev-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekit_agent_develop" = {
      name              = "/ecs/livekit-agent-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekit_agent_develop_service" = {
      name              = "/ecs/livekit-agent-develop-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekit_server_develop" = {
      name              = "/ecs/livekit-server-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekit_server_develop_service" = {
      name              = "/ecs/livekit-server-develop-service-"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekit_ui_develop" = {
      name              = "/ecs/livekit-ui-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_livekitui_develop" = {
      name              = "/ecs/livekitui-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_interview_recorder_egress_develop_service" = {
      name              = "/ecs/talliant-interview-recorder-egress-develop-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_interview_redis_develop" = {
      name              = "/ecs/talliant-interview-redis-develop"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_interview_redis_develop_service" = {
      name              = "/ecs/talliant-interview-redis-develop-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_kokoro_tts_dev" = {
      name              = "/ecs/talliant-kokoro-tts-dev"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_kokoro_tts_dev_service" = {
      name              = "/ecs/talliant-kokoro-tts-dev-service"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
  }

  cloudwatch_metric_alarm = {
    "scale_out_test_60" = {
      alarm_name                = "scale_out_test_60"
      comparison_operator       = "GreaterThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Maximum"
      threshold                 = 50
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = []
      ok_actions                = []
      insufficient_data_actions = []
      unit                      = "Percent"
      dimensions                = { "ClusterName" = "livekit-interview-develop", "ServiceName" = "talliant-kokoro-tts-dev-service" }
    }
    "scale_out_test_50" = {
      alarm_name                = "scale_out_test-50"
      comparison_operator       = "GreaterThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Average"
      threshold                 = 50
      treat_missing_data        = "missing"
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = [module.dev_integration.topic_arns["kokoro_sns_cloudwatch_dev"]]
      ok_actions                = []
      insufficient_data_actions = []
      dimensions                = { "ServiceName" = "talliant-kokoro-tts-dev-service", "ClusterName" = "livekit-interview-develop" }
    }
    "scale_in_test_30" = {
      alarm_name                = "scale-in-test-30"
      comparison_operator       = "LessThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Average"
      threshold                 = 30
      treat_missing_data        = "missing"
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = [module.dev_integration.topic_arns["kokoro_sns_cloudwatch_dev"]]
      ok_actions                = []
      insufficient_data_actions = []
      dimensions                = { "ServiceName" = "talliant-kokoro-tts-dev-service", "ClusterName" = "livekit-interview-develop" }
    }
    "kokoro_dev_scaling_scale_in_test_30" = {
      alarm_name                = "kokoro_dev_scaling_scale_in_test_30"
      comparison_operator       = "LessThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Maximum"
      threshold                 = 30.0
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = [module.dev_autoscaling.policy_arns["scale_in_cpu_step"]]
      ok_actions                = []
      insufficient_data_actions = []
      unit                      = "Percent"
      dimensions                = { "ClusterName" = "livekit-interview-develop", "ServiceName" = "talliant-kokoro-tts-dev-service" }
    }
    "kokoro_dev_scaling_scale_in_test_70" = {
      alarm_name                = "kokoro_dev_scaling_scale_in_test_70"
      comparison_operator       = "GreaterThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Maximum"
      threshold                 = 70.0
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = []
      ok_actions                = []
      insufficient_data_actions = []
      unit                      = "Percent"
      dimensions                = { "ClusterName" = "livekit-interview-develop", "ServiceName" = "talliant-kokoro-tts-dev-service" }
    }
    "dev_kokoro_tts_cpu_scale_in_25" = {
      alarm_name                = "dev-kokoro-tts-cpu-scale-in-25"
      comparison_operator       = "LessThanOrEqualToThreshold"
      evaluation_periods        = 3
      metric_name               = "CPUUtilization-scale-in-kokoro-dev"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Average"
      threshold                 = 25.0
      treat_missing_data        = "missing"
      datapoints_to_alarm       = 3
      actions_enabled           = true
      alarm_actions             = [module.dev_integration.topic_arns["kokoro_sns_cloudwatch_dev"]]
      ok_actions                = []
      insufficient_data_actions = []
      dimensions                = { "ServiceName" = "talliant-kokoro-tts-dev-service", "ClusterName" = "livekit-interview-develop" }
    }
    "dev_kokoro_tts_cpu_scale_out_40" = {
      alarm_name                = "dev-kokoro-tts-cpu-scale-out-40"
      comparison_operator       = "GreaterThanThreshold"
      evaluation_periods        = 2
      metric_name               = "CPUUtilization-kokoro-dev"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Average"
      threshold                 = 40.0
      treat_missing_data        = "missing"
      datapoints_to_alarm       = 2
      actions_enabled           = true
      alarm_actions             = [module.dev_integration.topic_arns["kokoro_sns_cloudwatch_dev"]]
      ok_actions                = []
      insufficient_data_actions = []
      dimensions                = { "ServiceName" = "talliant-kokoro-tts-dev-service", "ClusterName" = "livekit-interview-develop" }
    }
    "kokoro_dev_scaling" = {
      alarm_name                = "kokoro_dev_scaling"
      comparison_operator       = "GreaterThanOrEqualToThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 60
      statistic                 = "Maximum"
      threshold                 = 40.0
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = []
      ok_actions                = []
      insufficient_data_actions = []
      unit                      = "Percent"
      dimensions                = { "ClusterName" = "livekit-interview-develop", "ServiceName" = "talliant-kokoro-tts-dev-service" }
    }
  }
}

module "dev_monitoring" {
  source                  = "../../../modules/monitoring"
  adoption_approved       = var.adoption_approved
  cloudwatch_log_group    = local.cloudwatch_log_group
  cloudwatch_metric_alarm = local.cloudwatch_metric_alarm
}

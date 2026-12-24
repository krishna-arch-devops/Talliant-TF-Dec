locals {
  cloudwatch_log_group = {
    "aws_codebuild_talliantwebsite_api" = {
      name              = "/aws/codebuild/Talliantwebsite-api"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_ecs_containerinsights_talliantweb_cluster_performance" = {
      name              = "/aws/ecs/containerinsights/Talliantweb-cluster/performance"
      retention_in_days = 1
      log_group_class   = "STANDARD"
    }
    "aws_rds_instance_talliant_db_error" = {
      name              = "/aws/rds/instance/talliant-db/error"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "aws_rds_instance_talliantwebsite_db_error" = {
      name              = "/aws/rds/instance/talliantwebsite-db/error"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliantweb_api_task" = {
      name              = "/ecs/Talliantweb-api-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_calling_task" = {
      name              = "/ecs/talliant-calling-task"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
    "ecs_talliant_interview_recorder_egress" = {
      name              = "/ecs/talliant-interview-recorder-egress"
      log_group_class   = "STANDARD"
      retention_in_days = 0
    }
  }

  cloudwatch_metric_alarm = {
    "talliantweb_ecs_cpu_exceeds_70_percent" = {
      alarm_name                = "Talliantweb-ECS-CPU-Exceeds-70-Percent"
      comparison_operator       = "GreaterThanThreshold"
      evaluation_periods        = 1
      metric_name               = "CPUUtilization"
      namespace                 = "AWS/ECS"
      period                    = 300
      statistic                 = "Average"
      threshold                 = 70.0
      treat_missing_data        = "missing"
      datapoints_to_alarm       = 1
      actions_enabled           = true
      alarm_actions             = [module.shared_integration.topic_arns["talliantweb_ecs_scaling_notifications"]]
      ok_actions                = []
      insufficient_data_actions = []
      dimensions                = { "ServiceName" = "Talliantweb-Prod-task-service", "ClusterName" = "Talliantweb-cluster" }
    }
  }
}

module "shared_monitoring" {
  source                  = "../../../modules/monitoring"
  adoption_approved       = var.adoption_approved
  cloudwatch_log_group    = local.cloudwatch_log_group
  cloudwatch_metric_alarm = local.cloudwatch_metric_alarm
}

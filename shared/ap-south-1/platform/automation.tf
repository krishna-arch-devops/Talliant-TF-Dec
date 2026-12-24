locals {
  cloudwatch_event_rule = {
    "prod_cron_task_stopped_alert" = {
      name           = "prod-cron-task-stopped-alert"
      description    = ""
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.ecs\"],\"detail-type\":[\"ECS Task State Change\"],\"detail\":{\"lastStatus\":[\"STOPPED\"]}}"
      state          = "DISABLED"
    }
    "ecs_service_desired_count_events_to_sns" = {
      name           = "ecs-service-desired-count-events-to-sns"
      description    = ""
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.ecs\"],\"detail-type\":[\"ECS Service Action\"],\"detail\":{\"eventName\":[\"SERVICE_STEADY_STATE\"]}}"
      state          = "ENABLED"
    }
    "ecs_scaling_events_to_sns" = {
      name           = "ecs-scaling-events-to-sns"
      description    = "Send autoscaling details to teams via SNS"
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.application-autoscaling\"],\"detail-type\":[\"Application Auto Scaling Activity State Change\"],\"detail\":{\"serviceNamespace\":[\"ecs\"]}}"
      state          = "DISABLED"
    }
    "securityhub_email_alerts_talliant" = {
      name           = "SecurityHub-Email-Alerts-talliant"
      description    = "Sends AWS Security Hub findings to email created16-12-2026"
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.securityhub\"],\"detail-type\":[\"Security Hub Findings - Imported\"],\"detail\":{\"findings\":{\"Severity\":{\"Label\":[\"CRITICAL\",\"HIGH\",\"MEDIUM\"]},\"Workflow\":{\"Status\":[\"NEW\"]},\"RecordState\":[\"ACTIVE\"]}}}"
      state          = "DISABLED"
    }
    "talliantweb_ecs_instance_scaling_monitor" = {
      name           = "Talliantweb_ecs_instance_scaling_monitor"
      description    = ""
      event_bus_name = "default"
      event_pattern  = "{\"source\":[\"aws.ecs\"],\"detail-type\":[\"ECS Task State Change\"],\"detail\":{\"clusterArn\":[\"arn:aws:ecs:ap-south-1:747901701678:cluster/Talliantweb-cluster\"],\"lastStatus\":[\"RUNNING\",\"STOPPED\"]}}"
      state          = "ENABLED"
    }
  }

  cloudwatch_event_target = {
    "prod_cron_task_stopped_alert_id1dd2b687_0ede_45d7_b493_328b49462a9c" = {
      rule_key       = "prod_cron_task_stopped_alert"
      target_id      = "Id1dd2b687-0ede-45d7-b493-328b49462a9c"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_2036592138"
      arn            = module.shared_integration.topic_arns["prod_cron_alerts"]
      event_bus_name = "default"
    }
    "ecs_service_desired_count_events_to_sns_ida6efda3b_b2a2_4e4c_a66a_59b2191c9bb3" = {
      rule_key       = "ecs_service_desired_count_events_to_sns"
      target_id      = "Ida6efda3b-b2a2-4e4c-a66a-59b2191c9bb3"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_1756168522"
      arn            = module.shared_integration.topic_arns["ecs_scaling_alerts_topic"]
      event_bus_name = "default"
    }
    "ecs_scaling_events_to_sns_idb253ca2a_dfcb_4176_84de_086605547590" = {
      rule_key       = "ecs_scaling_events_to_sns"
      target_id      = "Idb253ca2a-dfcb-4176-84de-086605547590"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_1368891468"
      arn            = module.shared_integration.topic_arns["ecs_scaling_alerts_topic"]
      event_bus_name = "default"
    }
    "securityhub_email_alerts_talliant_idec460bab_421a_43ea_bde6_acc02ea4f4f2" = {
      arn            = "arn:aws:sns:ap-south-1:${local.aws_account_id}:AWS-Security-Alerts"
      target_id      = "Idec460bab-421a-43ea-bde6-acc02ea4f4f2"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_1448803150"
      rule_key       = "securityhub_email_alerts_talliant"
      event_bus_name = "default"
    }
    "talliantweb_ecs_instance_scaling_monitor_id6992c72e_bf99_4d85_bc6e_f50d3edb572c" = {
      arn            = module.shared_integration.topic_arns["talliantweb_ecs_scaling_notifications"]
      target_id      = "Id6992c72e-bf99-4d85-bc6e-f50d3edb572c"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/Amazon_EventBridge_Invoke_Sns_1078046292"
      rule_key       = "talliantweb_ecs_instance_scaling_monitor"
      event_bus_name = "default"
    }
  }
}

module "shared_automation" {
  source                  = "../../../modules/automation"
  adoption_approved       = var.adoption_approved
  cloudwatch_event_rule   = local.cloudwatch_event_rule
  cloudwatch_event_target = local.cloudwatch_event_target
}

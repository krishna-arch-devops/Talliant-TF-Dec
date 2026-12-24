locals {
  appautoscaling_policy = {
    "recorder_test_29_04_2026" = {
      name               = "recorder-test-29-04-2026"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/livekit-interview-develop/talliant-interview-recorder-egress-develop-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 70.0
          scale_in_cooldown  = 300
          scale_out_cooldown = 60
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "test_kokoro_tts" = {
      name               = "test_kokoro_tts"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/livekit-interview-develop/livekit-agent-develop-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 70.0
          scale_in_cooldown  = 0
          scale_out_cooldown = 0
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "qa_scaling_test_ui" = {
      name               = "QA-Scaling-Test-UI"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-interview-ui-svc"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 75.0
          scale_in_cooldown  = 120
          scale_out_cooldown = 60
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "qa_scaling_test_egress" = {
      name               = "QA-Scaling-Test-Egress"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-interview-recorder-egress-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 75.0
          scale_in_cooldown  = 120
          scale_out_cooldown = 60
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "qa_scaling_test_livekit_server" = {
      name               = "QA-Scaling-Test-Livekit-Server"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-livekit-server"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 75.0
          scale_in_cooldown  = 300
          scale_out_cooldown = 300
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "qa_scaling_test_livekit_agent" = {
      name               = "QA-Scaling-Test-Livekit-Agent"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-livekit-agent-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 50.0
          scale_in_cooldown  = 600
          scale_out_cooldown = 30
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "qa_scaling_test_redis" = {
      name               = "QA-Scaling-Test-Redis"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-redis-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 75.0
          scale_in_cooldown  = 120
          scale_out_cooldown = 60
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
  }

  appautoscaling_target = {
    "service_talliant_qa_ecs_cluster_talliant_qa_livekit_server" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-livekit-server"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = false
          dynamic_scaling_out_suspended = false
          scheduled_scaling_suspended   = false
        },
      ]
    }
    "service_talliant_qa_ecs_cluster_talliant_qa_livekit_agent_task_service" = {
      max_capacity       = 8
      min_capacity       = 1
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-livekit-agent-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = false
          dynamic_scaling_out_suspended = false
          scheduled_scaling_suspended   = false
        },
      ]
    }
    "service_talliant_qa_ecs_cluster_talliant_qa_interview_ui_svc" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-interview-ui-svc"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = false
          dynamic_scaling_out_suspended = false
          scheduled_scaling_suspended   = false
        },
      ]
    }
    "service_talliant_qa_ecs_cluster_talliant_qa_redis_service" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-redis-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = false
          dynamic_scaling_out_suspended = false
          scheduled_scaling_suspended   = false
        },
      ]
    }
    "service_talliant_qa_ecs_cluster_talliant_qa_interview_recorder_egress_service" = {
      max_capacity       = 8
      min_capacity       = 3
      resource_id        = "service/talliant-qa-ecs-cluster/talliant-qa-interview-recorder-egress-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = false
          dynamic_scaling_out_suspended = false
          scheduled_scaling_suspended   = false
        },
      ]
    }
  }
}

module "qa_autoscaling" {
  source                = "../../../modules/autoscaling"
  adoption_approved     = var.adoption_approved
  appautoscaling_policy = local.appautoscaling_policy
  appautoscaling_target = local.appautoscaling_target
}

locals {
  appautoscaling_policy = {
    "prod_ui" = {
      name               = "Prod-UI"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-interview-ui-task-service-sb1mfcxd"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 50.0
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
    "chatbotcpuscaling" = {
      name               = "chatbotcpuscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/Talliantweb-cluster/talliant-prod-chatbot-service"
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
    "prod_autoscaling" = {
      name               = "Prod-AutoScaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-livekit-agent-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 80.0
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
    "talliantwebtracking" = {
      name               = "Talliantwebtracking"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/Talliantweb-cluster/Talliantweb-Prod-task-service"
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
    "recorder_prod" = {
      name               = "Recorder-Prod"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-interview-recorder-egress-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 50.0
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
    "prod_livekit_server" = {
      name               = "Prod-Livekit-server"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-livekit-server-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 50.0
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
    "prod_redis" = {
      name               = "prod-Redis"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-redis-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 50.0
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
    "kokoro_talliant_speech_to_text_autoscaling" = {
      name               = "kokoro.talliant-speech-to-text-autoscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-kokoro-tts-prod-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 40.0
          scale_in_cooldown  = 300
          scale_out_cooldown = 20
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
    "service_talliant_prod_ecs_cluster_talliant_kokoro_tts_prod_service" = {
      max_capacity       = 10
      min_capacity       = 5
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-kokoro-tts-prod-service"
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
    "service_talliant_prod_ecs_cluster_talliant_prod_redis_service" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-redis-service"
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
    "service_talliant_prod_ecs_cluster_talliant_prod_livekit_agent_task_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-livekit-agent-task-service"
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
    "service_talliant_prod_ecs_cluster_talliant_prod_interview_recorder_egress_task_service" = {
      max_capacity       = 8
      min_capacity       = 3
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-interview-recorder-egress-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      role_arn           = "arn:aws:iam::${local.aws_account_id}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"
      suspended_state = [
        {
          dynamic_scaling_in_suspended  = true
          dynamic_scaling_out_suspended = true
          scheduled_scaling_suspended   = true
        },
      ]
    }
    "service_talliant_prod_ecs_cluster_talliant_prod_interview_ui_task_service_sb1mfcxd" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-interview-ui-task-service-sb1mfcxd"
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
    "service_talliantweb_cluster_talliant_prod_chatbot_service" = {
      max_capacity       = 3
      min_capacity       = 1
      resource_id        = "service/Talliantweb-cluster/talliant-prod-chatbot-service"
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
    "service_talliant_prod_ecs_cluster_talliant_prod_livekit_server_task_service" = {
      max_capacity       = 6
      min_capacity       = 1
      resource_id        = "service/talliant-PROD-ecs-cluster/talliant-PROD-livekit-server-task-service"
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
    "service_talliantweb_cluster_talliantweb_prod_task_service" = {
      max_capacity       = 3
      min_capacity       = 1
      resource_id        = "service/Talliantweb-cluster/Talliantweb-Prod-task-service"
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

module "prod_autoscaling" {
  source                = "../../../modules/autoscaling"
  adoption_approved     = var.adoption_approved
  appautoscaling_policy = local.appautoscaling_policy
  appautoscaling_target = local.appautoscaling_target
}

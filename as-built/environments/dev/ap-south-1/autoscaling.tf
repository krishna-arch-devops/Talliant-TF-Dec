locals {
  appautoscaling_policy = {
    "scale_out_cpu_step" = {
      name               = "scale-out-cpu-step"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/livekit-interview-develop/talliant-kokoro-tts-dev-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 60.0
          scale_out_cooldown = 20
          disable_scale_in   = false
          predefined_metric_specification = [
            {
              predefined_metric_type = "ECSServiceAverageCPUUtilization"
            },
          ]
        },
      ]
    }
    "scale_in_cpu_step" = {
      name               = "scale-in-cpu-step"
      policy_type        = "StepScaling"
      resource_id        = "service/livekit-interview-develop/talliant-kokoro-tts-dev-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      step_scaling_policy_configuration = [
        {
          adjustment_type         = "ChangeInCapacity"
          cooldown                = 300
          metric_aggregation_type = "Maximum"
          step_adjustment = [
            {
              scaling_adjustment          = -1
              metric_interval_upper_bound = 0.0
            },
          ]
        },
      ]
    }
  }

  appautoscaling_target = {
    "service_livekit_interview_develop_talliant_kokoro_tts_dev_service" = {
      max_capacity       = 8
      min_capacity       = 5
      resource_id        = "service/livekit-interview-develop/talliant-kokoro-tts-dev-service"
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
    "service_livekit_interview_develop_livekit_agent_develop_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/livekit-interview-develop/livekit-agent-develop-service"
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
    "service_livekit_interview_develop_talliant_interview_recorder_egress_develop_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/livekit-interview-develop/talliant-interview-recorder-egress-develop-service"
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
  }
}

module "dev_autoscaling" {
  source                = "../../../modules/autoscaling"
  adoption_approved     = var.adoption_approved
  appautoscaling_policy = local.appautoscaling_policy
  appautoscaling_target = local.appautoscaling_target
}

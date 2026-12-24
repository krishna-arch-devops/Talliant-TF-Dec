locals {
  appautoscaling_policy = {
    "talliantwebsiteapi" = {
      name               = "Talliantwebsiteapi"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/Talliantweb-cluster/Talliantweb-api-task-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 70.0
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
  }

  appautoscaling_target = {
    "service_talliantweb_cluster_talliantweb_api_task_service" = {
      max_capacity       = 2
      min_capacity       = 1
      resource_id        = "service/Talliantweb-cluster/Talliantweb-api-task-service"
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

module "shared_autoscaling" {
  source                = "../../../modules/autoscaling"
  adoption_approved     = var.adoption_approved
  appautoscaling_policy = local.appautoscaling_policy
  appautoscaling_target = local.appautoscaling_target
}

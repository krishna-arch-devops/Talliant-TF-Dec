locals {
  appautoscaling_policy = {
    "profile_task_prod_autoscaling" = {
      name               = "profile-task-prod-autoscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-profile-task-prod-service"
      scalable_dimension = "ecs:service:DesiredCount"
      service_namespace  = "ecs"
      target_tracking_scaling_policy_configuration = [
        {
          target_value       = 60.0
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
    "candidate_portal_task_prod_autoscaling" = {
      name               = "candidate -portal-task-prod-autoscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-candidate-portal-task-prod-service"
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
    "email_task_prod_autoscalling" = {
      name               = "Email-task-prod-autoscalling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-email-task-prod-service-3xfccczb"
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
    "fronted_prod_autoscaling" = {
      name               = "fronted-prod-autoscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-frontend-prod-service"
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
    "calling_taks_autoscaling_prod" = {
      name               = "calling-taks-autoscaling-prod"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-calling-task-prod-service"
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
    "interview_taks_prod_autoscaling" = {
      name               = "interview-taks-prod-autoscaling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-interview-task-prod"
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
    "redis_prod_autoscallling" = {
      name               = "redis-prod-autoscallling"
      policy_type        = "TargetTrackingScaling"
      resource_id        = "service/talliantprod-ecs-cluster/talliant-PROD-redis-service"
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
  }

  appautoscaling_target = {
    "service_talliantprod_ecs_cluster_talliant_frontend_prod_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-frontend-prod-service"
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
    "service_talliantprod_ecs_cluster_talliant_email_task_prod_service_3xfccczb" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-email-task-prod-service-3xfccczb"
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
    "service_talliantprod_ecs_cluster_talliant_profile_task_prod_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-profile-task-prod-service"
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
    "service_talliantprod_ecs_cluster_talliant_interview_task_prod" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-interview-task-prod"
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
    "service_talliantprod_ecs_cluster_talliant_prod_redis_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-PROD-redis-service"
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
    "service_talliantprod_ecs_cluster_talliant_calling_task_prod_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-calling-task-prod-service"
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
    "service_talliantprod_ecs_cluster_talliant_candidate_portal_task_prod_service" = {
      max_capacity       = 5
      min_capacity       = 1
      resource_id        = "service/talliantprod-ecs-cluster/talliant-candidate-portal-task-prod-service"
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

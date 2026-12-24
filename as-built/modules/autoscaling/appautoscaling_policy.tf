resource "aws_appautoscaling_policy" "this" {
  for_each = var.appautoscaling_policy

  name               = each.value.name
  policy_type        = each.value.policy_type
  resource_id        = each.value.resource_id
  scalable_dimension = each.value.scalable_dimension
  service_namespace  = each.value.service_namespace
  dynamic "target_tracking_scaling_policy_configuration" {
    for_each = each.value.target_tracking_scaling_policy_configuration
    content {
      target_value       = target_tracking_scaling_policy_configuration.value.target_value
      scale_out_cooldown = target_tracking_scaling_policy_configuration.value.scale_out_cooldown
      disable_scale_in   = target_tracking_scaling_policy_configuration.value.disable_scale_in
      dynamic "predefined_metric_specification" {
        for_each = target_tracking_scaling_policy_configuration.value.predefined_metric_specification
        content {
          predefined_metric_type = predefined_metric_specification.value.predefined_metric_type
        }
      }
      scale_in_cooldown = target_tracking_scaling_policy_configuration.value.scale_in_cooldown
    }
  }
  dynamic "step_scaling_policy_configuration" {
    for_each = each.value.step_scaling_policy_configuration
    content {
      adjustment_type         = step_scaling_policy_configuration.value.adjustment_type
      cooldown                = step_scaling_policy_configuration.value.cooldown
      metric_aggregation_type = step_scaling_policy_configuration.value.metric_aggregation_type
      dynamic "step_adjustment" {
        for_each = step_scaling_policy_configuration.value.step_adjustment
        content {
          scaling_adjustment          = step_adjustment.value.scaling_adjustment
          metric_interval_upper_bound = step_adjustment.value.metric_interval_upper_bound
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

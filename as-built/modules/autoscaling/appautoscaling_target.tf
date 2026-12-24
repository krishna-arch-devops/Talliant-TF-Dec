resource "aws_appautoscaling_target" "this" {
  for_each = var.appautoscaling_target

  max_capacity       = each.value.max_capacity
  min_capacity       = each.value.min_capacity
  resource_id        = each.value.resource_id
  scalable_dimension = each.value.scalable_dimension
  service_namespace  = each.value.service_namespace
  role_arn           = each.value.role_arn
  dynamic "suspended_state" {
    for_each = each.value.suspended_state
    content {
      dynamic_scaling_in_suspended  = suspended_state.value.dynamic_scaling_in_suspended
      dynamic_scaling_out_suspended = suspended_state.value.dynamic_scaling_out_suspended
      scheduled_scaling_suspended   = suspended_state.value.scheduled_scaling_suspended
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

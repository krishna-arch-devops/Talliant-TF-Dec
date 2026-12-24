resource "aws_scheduler_schedule" "this" {
  for_each = toset(nonsensitive(keys(var.scheduler_schedule)))

  name                         = var.scheduler_schedule[each.key].name
  group_name                   = var.scheduler_schedule[each.key].group_name
  state                        = var.scheduler_schedule[each.key].state
  schedule_expression          = var.scheduler_schedule[each.key].schedule_expression
  schedule_expression_timezone = var.scheduler_schedule[each.key].schedule_expression_timezone
  start_date                   = var.scheduler_schedule[each.key].start_date
  action_after_completion      = var.scheduler_schedule[each.key].action_after_completion
  dynamic "flexible_time_window" {
    for_each = var.scheduler_schedule[each.key].flexible_time_window
    content {
      mode = flexible_time_window.value.mode
    }
  }
  dynamic "target" {
    for_each = var.scheduler_schedule[each.key].target
    content {
      arn      = target.value.function_key == null ? target.value.arn : aws_lambda_function.this[target.value.function_key].arn
      role_arn = target.value.role_arn
      input    = target.value.input
      dynamic "retry_policy" {
        for_each = target.value.retry_policy
        content {
          maximum_event_age_in_seconds = retry_policy.value.maximum_event_age_in_seconds
          maximum_retry_attempts       = retry_policy.value.maximum_retry_attempts
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

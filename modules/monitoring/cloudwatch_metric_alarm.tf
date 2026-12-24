resource "aws_cloudwatch_metric_alarm" "this" {
  for_each = var.cloudwatch_metric_alarm

  alarm_name                = each.value.alarm_name
  comparison_operator       = each.value.comparison_operator
  evaluation_periods        = each.value.evaluation_periods
  metric_name               = each.value.metric_name
  namespace                 = each.value.namespace
  period                    = each.value.period
  statistic                 = each.value.statistic
  threshold                 = each.value.threshold
  treat_missing_data        = each.value.treat_missing_data
  datapoints_to_alarm       = each.value.datapoints_to_alarm
  actions_enabled           = each.value.actions_enabled
  alarm_actions             = each.value.alarm_actions
  ok_actions                = each.value.ok_actions
  insufficient_data_actions = each.value.insufficient_data_actions
  dimensions                = each.value.dimensions
  unit                      = each.value.unit

  lifecycle {
    prevent_destroy = true
  }
}

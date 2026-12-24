resource "aws_cloudwatch_event_target" "this" {
  for_each = var.cloudwatch_event_target

  arn            = each.value.arn
  target_id      = each.value.target_id
  role_arn       = each.value.role_arn
  rule           = aws_cloudwatch_event_rule.this[each.value.rule_key].name
  event_bus_name = each.value.event_bus_name

  lifecycle {
    prevent_destroy = true
  }
}

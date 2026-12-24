resource "aws_cloudwatch_event_rule" "this" {
  for_each = var.cloudwatch_event_rule

  name           = each.value.name
  description    = each.value.description
  event_bus_name = each.value.event_bus_name
  event_pattern  = each.value.event_pattern
  state          = each.value.state

  lifecycle {
    prevent_destroy = true
  }
}

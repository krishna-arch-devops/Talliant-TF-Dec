resource "aws_sns_topic" "this" {
  for_each = var.sns_topic

  name           = each.value.name
  policy         = each.value.policy
  display_name   = each.value.display_name
  tags           = each.value.tags
  tracing_config = each.value.tracing_config

  lifecycle {
    prevent_destroy = true
  }
}

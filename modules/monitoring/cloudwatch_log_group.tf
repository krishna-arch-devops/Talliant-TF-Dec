resource "aws_cloudwatch_log_group" "this" {
  for_each = var.cloudwatch_log_group

  name              = each.value.name
  log_group_class   = each.value.log_group_class
  retention_in_days = each.value.retention_in_days

  lifecycle {
    prevent_destroy = true
  }
}

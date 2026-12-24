resource "aws_iam_role" "this" {
  for_each = var.iam_role

  name                 = each.value.name
  path                 = each.value.path
  max_session_duration = each.value.max_session_duration
  assume_role_policy   = each.value.assume_role_policy
  tags                 = each.value.tags
  description          = each.value.description

  lifecycle {
    prevent_destroy = true
  }
}

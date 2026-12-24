resource "aws_iam_role_policy" "this" {
  for_each = var.iam_role_policy

  name   = each.value.name
  role   = aws_iam_role.this[each.value.role_key].name
  policy = each.value.policy

  lifecycle {
    prevent_destroy = true
  }
}

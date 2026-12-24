resource "aws_iam_role_policy_attachment" "this" {
  for_each = var.iam_role_policy_attachment

  role       = aws_iam_role.this[each.value.role_key].name
  policy_arn = each.value.policy_key == null ? each.value.policy_arn : aws_iam_policy.this[each.value.policy_key].arn

  lifecycle {
    prevent_destroy = true
  }
}

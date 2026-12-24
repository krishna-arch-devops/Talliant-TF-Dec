resource "aws_iam_policy" "this" {
  for_each = var.iam_policy

  name   = each.value.name
  path   = each.value.path
  policy = each.value.policy

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ecr_repository_policy" "this" {
  for_each = var.repository_policies

  repository = aws_ecr_repository.this[each.key].name
  policy     = each.value

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ecr_lifecycle_policy" "this" {
  for_each = var.lifecycle_policies

  repository = aws_ecr_repository.this[each.key].name
  policy     = each.value

  lifecycle {
    prevent_destroy = true
  }
}

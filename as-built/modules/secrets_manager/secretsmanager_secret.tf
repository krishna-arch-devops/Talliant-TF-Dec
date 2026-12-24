resource "aws_secretsmanager_secret" "this" {
  for_each = var.secretsmanager_secret

  name        = each.value.name
  description = each.value.description
  tags        = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

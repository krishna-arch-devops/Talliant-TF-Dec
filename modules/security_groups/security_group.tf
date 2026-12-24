resource "aws_security_group" "this" {
  for_each = var.security_group

  name        = each.value.name
  description = each.value.description
  vpc_id      = each.value.vpc_id
  tags        = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

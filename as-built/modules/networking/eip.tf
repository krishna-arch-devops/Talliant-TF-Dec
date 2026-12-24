resource "aws_eip" "this" {
  for_each = var.eip

  domain = each.value.domain
  tags   = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_internet_gateway" "this" {
  for_each = var.internet_gateway

  vpc_id = each.value.vpc_key == null ? null : aws_vpc.this[each.value.vpc_key].id
  tags   = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

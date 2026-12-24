resource "aws_route_table" "this" {
  for_each = var.route_table

  vpc_id = aws_vpc.this[each.value.vpc_key].id
  tags   = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

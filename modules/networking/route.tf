resource "aws_route" "this" {
  for_each = var.route

  route_table_id         = aws_route_table.this[each.value.route_table_key].id
  destination_cidr_block = each.value.destination_cidr_block
  nat_gateway_id         = each.value.nat_gateway_key == null ? null : aws_nat_gateway.this[each.value.nat_gateway_key].id
  gateway_id             = each.value.internet_gateway_key == null ? null : aws_internet_gateway.this[each.value.internet_gateway_key].id
  transit_gateway_id     = each.value.transit_gateway_id

  lifecycle {
    prevent_destroy = true
  }
}

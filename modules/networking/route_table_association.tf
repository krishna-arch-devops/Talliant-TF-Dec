resource "aws_route_table_association" "this" {
  for_each = var.route_table_association

  route_table_id = aws_route_table.this[each.value.route_table_key].id
  subnet_id      = each.value.subnet_key == null ? null : aws_subnet.this[each.value.subnet_key].id

  lifecycle {
    prevent_destroy = true
  }
}

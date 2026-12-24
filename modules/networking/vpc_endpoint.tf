resource "aws_vpc_endpoint" "this" {
  for_each = var.vpc_endpoint

  vpc_id            = aws_vpc.this[each.value.vpc_key].id
  service_name      = each.value.service_name
  vpc_endpoint_type = each.value.vpc_endpoint_type
  route_table_ids   = [for key in each.value.route_table_keys : aws_route_table.this[key].id]
  policy            = each.value.policy
  tags              = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

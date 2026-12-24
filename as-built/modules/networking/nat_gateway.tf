resource "aws_nat_gateway" "this" {
  for_each = var.nat_gateway

  subnet_id         = each.value.subnet_key == null ? null : aws_subnet.this[each.value.subnet_key].id
  connectivity_type = each.value.connectivity_type
  allocation_id     = each.value.eip_key == null ? null : aws_eip.this[each.value.eip_key].allocation_id
  tags              = each.value.tags
  vpc_id            = each.value.vpc_key == null ? null : aws_vpc.this[each.value.vpc_key].id
  availability_mode = each.value.availability_mode

  lifecycle {
    prevent_destroy = true
  }
}

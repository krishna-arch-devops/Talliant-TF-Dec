resource "aws_subnet" "this" {
  for_each = var.subnet

  vpc_id                          = aws_vpc.this[each.value.vpc_key].id
  cidr_block                      = each.value.cidr_block
  availability_zone               = each.value.availability_zone
  map_public_ip_on_launch         = each.value.map_public_ip_on_launch
  assign_ipv6_address_on_creation = each.value.assign_ipv6_address_on_creation
  enable_dns64                    = each.value.enable_dns64
  tags                            = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

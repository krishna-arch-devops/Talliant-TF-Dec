resource "aws_vpc_security_group_egress_rule" "this" {
  for_each = var.vpc_security_group_egress_rule

  ip_protocol                  = each.value.ip_protocol
  cidr_ipv4                    = each.value.cidr_ipv4
  security_group_id            = aws_security_group.this[each.value.security_group_key].id
  tags                         = each.value.tags
  from_port                    = each.value.from_port
  to_port                      = each.value.to_port
  description                  = each.value.description
  referenced_security_group_id = each.value.referenced_group_key == null ? each.value.referenced_security_group_id : aws_security_group.this[each.value.referenced_group_key].id

  lifecycle {
    prevent_destroy = true
  }
}

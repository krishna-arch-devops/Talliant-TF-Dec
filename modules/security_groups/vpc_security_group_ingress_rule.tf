resource "aws_vpc_security_group_ingress_rule" "this" {
  for_each = var.vpc_security_group_ingress_rule

  ip_protocol                  = each.value.ip_protocol
  security_group_id            = aws_security_group.this[each.value.security_group_key].id
  referenced_security_group_id = each.value.referenced_group_key == null ? each.value.referenced_security_group_id : aws_security_group.this[each.value.referenced_group_key].id
  tags                         = each.value.tags
  from_port                    = each.value.from_port
  to_port                      = each.value.to_port
  cidr_ipv4                    = each.value.cidr_ipv4
  cidr_ipv6                    = each.value.cidr_ipv6
  description                  = each.value.description

  lifecycle {
    prevent_destroy = true
  }
}

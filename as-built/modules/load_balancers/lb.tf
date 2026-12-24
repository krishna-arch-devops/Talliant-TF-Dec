resource "aws_lb" "this" {
  for_each = var.lb

  name                             = each.value.name
  load_balancer_type               = each.value.load_balancer_type
  ip_address_type                  = each.value.ip_address_type
  security_groups                  = each.value.security_groups
  internal                         = each.value.internal
  subnets                          = each.value.subnets
  enable_deletion_protection       = each.value.enable_deletion_protection
  enable_cross_zone_load_balancing = each.value.enable_cross_zone_load_balancing
  idle_timeout                     = each.value.idle_timeout
  drop_invalid_header_fields       = each.value.drop_invalid_header_fields
  enable_http2                     = each.value.enable_http2

  lifecycle {
    prevent_destroy = true
  }
}

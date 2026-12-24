resource "aws_lb_target_group" "this" {
  for_each = var.lb_target_group

  name             = each.value.name
  port             = each.value.port
  protocol         = each.value.protocol
  vpc_id           = each.value.vpc_id
  target_type      = each.value.target_type
  protocol_version = each.value.protocol_version
  ip_address_type  = each.value.ip_address_type
  dynamic "health_check" {
    for_each = each.value.health_check
    content {
      enabled             = health_check.value.enabled
      protocol            = health_check.value.protocol
      port                = health_check.value.port
      path                = health_check.value.path
      interval            = health_check.value.interval
      timeout             = health_check.value.timeout
      healthy_threshold   = health_check.value.healthy_threshold
      unhealthy_threshold = health_check.value.unhealthy_threshold
      matcher             = health_check.value.matcher
    }
  }
  deregistration_delay = each.value.deregistration_delay

  lifecycle {
    prevent_destroy = true
  }
}

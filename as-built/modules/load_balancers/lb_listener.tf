resource "aws_lb_listener" "this" {
  for_each = var.lb_listener

  load_balancer_arn = aws_lb.this[each.value.load_balancer_key].arn
  port              = each.value.port
  protocol          = each.value.protocol
  dynamic "default_action" {
    for_each = each.value.default_action
    content {
      type  = default_action.value.type
      order = default_action.value.order
      dynamic "forward" {
        for_each = default_action.value.forward
        content {
          dynamic "target_group" {
            for_each = forward.value.target_group
            content {
              arn    = target_group.value.target_group_key == null ? target_group.value.arn : aws_lb_target_group.this[target_group.value.target_group_key].arn
              weight = target_group.value.weight
            }
          }
          dynamic "stickiness" {
            for_each = forward.value.stickiness
            content {
              enabled  = stickiness.value.enabled
              duration = stickiness.value.duration
            }
          }
        }
      }
      dynamic "redirect" {
        for_each = default_action.value.redirect
        content {
          protocol    = redirect.value.protocol
          port        = redirect.value.port
          host        = redirect.value.host
          path        = redirect.value.path
          query       = redirect.value.query
          status_code = redirect.value.status_code
        }
      }
    }
  }
  ssl_policy      = each.value.ssl_policy
  certificate_arn = each.value.certificate_arn

  lifecycle {
    prevent_destroy = true
  }
}

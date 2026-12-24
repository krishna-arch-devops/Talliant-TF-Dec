resource "aws_lb_listener_rule" "this" {
  for_each = var.lb_listener_rule

  listener_arn = aws_lb_listener.this[each.value.listener_key].arn
  priority     = each.value.priority
  dynamic "action" {
    for_each = each.value.action
    content {
      type  = action.value.type
      order = action.value.order
      dynamic "forward" {
        for_each = action.value.forward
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
    }
  }
  dynamic "condition" {
    for_each = each.value.condition
    content {
      dynamic "host_header" {
        for_each = condition.value.host_header
        content {
          values = host_header.value.values
        }
      }
      dynamic "path_pattern" {
        for_each = condition.value.path_pattern
        content {
          values = path_pattern.value.values
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ecs_cluster" "this" {
  for_each = var.ecs_cluster

  name = each.value.name
  tags = each.value.tags
  dynamic "setting" {
    for_each = each.value.setting
    content {
      name  = setting.value.name
      value = setting.value.value
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

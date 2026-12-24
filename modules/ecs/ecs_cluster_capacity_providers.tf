resource "aws_ecs_cluster_capacity_providers" "this" {
  for_each = var.ecs_cluster_capacity_providers

  cluster_name       = aws_ecs_cluster.this[each.value.cluster_key].name
  capacity_providers = each.value.capacity_providers

  lifecycle {
    prevent_destroy = true
  }
}

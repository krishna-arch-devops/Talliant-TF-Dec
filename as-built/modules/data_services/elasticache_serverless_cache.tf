resource "aws_elasticache_serverless_cache" "this" {
  for_each = var.elasticache_serverless_cache

  name                     = each.value.name
  engine                   = each.value.engine
  major_engine_version     = each.value.major_engine_version
  description              = each.value.description
  security_group_ids       = each.value.security_group_ids
  subnet_ids               = each.value.subnet_ids
  snapshot_retention_limit = each.value.snapshot_retention_limit
  daily_snapshot_time      = each.value.daily_snapshot_time

  lifecycle {
    prevent_destroy = true
  }
}

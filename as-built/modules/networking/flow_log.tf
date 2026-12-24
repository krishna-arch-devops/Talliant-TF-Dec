resource "aws_flow_log" "this" {
  for_each = var.flow_log

  traffic_type             = each.value.traffic_type
  log_destination          = each.value.log_destination
  log_destination_type     = each.value.log_destination_type
  log_format               = each.value.log_format
  max_aggregation_interval = each.value.max_aggregation_interval
  vpc_id                   = each.value.vpc_key == null ? null : aws_vpc.this[each.value.vpc_key].id
  tags                     = each.value.tags
  dynamic "destination_options" {
    for_each = each.value.destination_options
    content {
      file_format                = destination_options.value.file_format
      hive_compatible_partitions = destination_options.value.hive_compatible_partitions
      per_hour_partition         = destination_options.value.per_hour_partition
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

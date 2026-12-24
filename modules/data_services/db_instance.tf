resource "aws_db_instance" "this" {
  for_each = var.db_instance

  identifier                          = each.value.identifier
  instance_class                      = each.value.instance_class
  engine                              = each.value.engine
  engine_version                      = each.value.engine_version
  allocated_storage                   = each.value.allocated_storage
  storage_type                        = each.value.storage_type
  storage_encrypted                   = each.value.storage_encrypted
  kms_key_id                          = each.value.kms_key_id
  multi_az                            = each.value.multi_az
  publicly_accessible                 = each.value.publicly_accessible
  port                                = each.value.port
  backup_retention_period             = each.value.backup_retention_period
  backup_window                       = each.value.backup_window
  maintenance_window                  = each.value.maintenance_window
  deletion_protection                 = each.value.deletion_protection
  auto_minor_version_upgrade          = each.value.auto_minor_version_upgrade
  copy_tags_to_snapshot               = each.value.copy_tags_to_snapshot
  iam_database_authentication_enabled = each.value.iam_database_authentication_enabled
  username                            = each.value.username
  vpc_security_group_ids              = each.value.vpc_security_group_ids
  db_subnet_group_name                = each.value.subnet_group_key == null ? null : aws_db_subnet_group.this[each.value.subnet_group_key].name
  parameter_group_name                = each.value.parameter_group_name
  option_group_name                   = each.value.option_group_name
  skip_final_snapshot                 = each.value.skip_final_snapshot
  tags                                = each.value.tags
  enabled_cloudwatch_logs_exports     = each.value.enabled_cloudwatch_logs_exports
  monitoring_interval                 = each.value.monitoring_interval
  monitoring_role_arn                 = each.value.monitoring_role_arn
  ca_cert_identifier                  = each.value.ca_cert_identifier
  performance_insights_enabled        = each.value.performance_insights_enabled
  database_insights_mode              = each.value.database_insights_mode
  network_type                        = each.value.network_type
  engine_lifecycle_support            = each.value.engine_lifecycle_support
  availability_zone                   = each.value.availability_zone
  iops                                = each.value.iops
  storage_throughput                  = each.value.storage_throughput

  lifecycle {
    prevent_destroy = true
  }
}

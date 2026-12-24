variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "elasticache_serverless_cache" {
  type = map(object({
    name                     = string
    engine                   = string
    major_engine_version     = optional(string)
    description              = optional(string)
    security_group_ids       = optional(set(string))
    subnet_ids               = optional(set(string))
    snapshot_retention_limit = optional(number)
    daily_snapshot_time      = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "db_instance" {
  description = "Instances reference subnet groups in this module. Credentials remain external."
  type = map(object({
    identifier                          = optional(string)
    instance_class                      = string
    engine                              = optional(string)
    engine_version                      = optional(string)
    allocated_storage                   = optional(number)
    storage_type                        = optional(string)
    storage_encrypted                   = optional(bool)
    kms_key_id                          = optional(string)
    multi_az                            = optional(bool)
    publicly_accessible                 = optional(bool)
    port                                = optional(number)
    backup_retention_period             = optional(number)
    backup_window                       = optional(string)
    maintenance_window                  = optional(string)
    deletion_protection                 = optional(bool)
    auto_minor_version_upgrade          = optional(bool)
    copy_tags_to_snapshot               = optional(bool)
    iam_database_authentication_enabled = optional(bool)
    username                            = optional(string)
    vpc_security_group_ids              = optional(set(string))
    subnet_group_key                    = optional(string)
    parameter_group_name                = optional(string)
    option_group_name                   = optional(string)
    skip_final_snapshot                 = optional(bool)
    tags                                = optional(map(string))
    enabled_cloudwatch_logs_exports     = optional(set(string))
    monitoring_interval                 = optional(number)
    monitoring_role_arn                 = optional(string)
    ca_cert_identifier                  = optional(string)
    performance_insights_enabled        = optional(bool)
    database_insights_mode              = optional(string)
    network_type                        = optional(string)
    engine_lifecycle_support            = optional(string)
    availability_zone                   = optional(string)
    iops                                = optional(number)
    storage_throughput                  = optional(number)
  }))
  default  = {}
  nullable = false
}

variable "db_subnet_group" {
  type = map(object({
    name        = optional(string)
    description = optional(string)
    subnet_ids  = set(string)
  }))
  default  = {}
  nullable = false
}

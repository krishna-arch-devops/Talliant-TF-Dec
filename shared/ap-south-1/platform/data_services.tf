locals {
  db_instance = {
    "talliant_db" = {
      identifier                          = "talliant-db"
      instance_class                      = "db.t3.micro"
      engine                              = "mysql"
      engine_version                      = local.platform_versions.mysql
      allocated_storage                   = 20
      storage_type                        = "gp3"
      storage_encrypted                   = true
      kms_key_id                          = "arn:aws:kms:ap-south-1:${local.aws_account_id}:key/65ac4cb6-644c-4ddc-b370-9ca0b204bd2f"
      multi_az                            = false
      publicly_accessible                 = false
      port                                = 3306
      backup_retention_period             = 7
      backup_window                       = "21:57-22:27"
      maintenance_window                  = "sat:08:26-sat:08:56"
      deletion_protection                 = false
      auto_minor_version_upgrade          = true
      copy_tags_to_snapshot               = true
      iam_database_authentication_enabled = false
      username                            = "admin"
      vpc_security_group_ids              = [module.shared_security_groups.security_group_ids["talliantweb_sg_db"]]
      subnet_group_key                    = "talliant"
      parameter_group_name                = "default.mysql8.4"
      option_group_name                   = "default:mysql-8-4"
      skip_final_snapshot                 = false
      tags                                = {}
      enabled_cloudwatch_logs_exports     = ["audit", "error", "general", "iam-db-auth-error", "slowquery"]
      monitoring_interval                 = 60
      monitoring_role_arn                 = "arn:aws:iam::${local.aws_account_id}:role/rds-monitoring-role"
      ca_cert_identifier                  = "rds-ca-rsa2048-g1"
      performance_insights_enabled        = false
      database_insights_mode              = "standard"
      network_type                        = "IPV4"
      engine_lifecycle_support            = "open-source-rds-extended-support-disabled"
      availability_zone                   = "ap-south-1a"
      iops                                = 3000
      storage_throughput                  = 125
    }
  }

  db_subnet_group = {
    "talliant" = {
      name        = "talliantdbsubentgroup"
      description = "db subnetgroup"
      subnet_ids  = ["subnet-09d2df39696e55937", "subnet-018980cfb3d13b5b4"]
    }
  }
}

module "shared_data_services" {
  source            = "../../../modules/data_services"
  adoption_approved = var.adoption_approved
  db_instance       = local.db_instance
  db_subnet_group   = local.db_subnet_group
}

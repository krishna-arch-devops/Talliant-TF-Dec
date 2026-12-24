locals {
  elasticache_serverless_cache = {
    "talliant_qa_redis" = {
      name                     = "talliant-qa-redis"
      engine                   = "redis"
      major_engine_version     = local.platform_versions.redis
      description              = " "
      security_group_ids       = [module.qa_security_groups.security_group_ids["talliant_qa_agent_sg"]]
      subnet_ids               = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
      snapshot_retention_limit = 0
      daily_snapshot_time      = "03:00"
    }
  }
}

module "qa_data_services" {
  source                       = "../../../modules/data_services"
  adoption_approved            = var.adoption_approved
  elasticache_serverless_cache = local.elasticache_serverless_cache
}

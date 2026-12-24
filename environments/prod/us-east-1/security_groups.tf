locals {
  security_group = {
    "talliant_redis_prod_sg" = {
      name        = "talliant-redis-prod-sg"
      description = "SG for Redis in Prod - container"
      vpc_id      = module.prod_networking.vpc_ids["talliantprod_vpc"]
      tags        = {}
    }
    "talliantprod_ecs_sg" = {
      name        = "talliantprod-ecs-sg"
      description = "ECS tasks SG for internal traffic"
      vpc_id      = module.prod_networking.vpc_ids["talliantprod_vpc"]
    }
    "talliant_prod_proctoring_ecs_sg" = {
      name        = "talliant-PROD-proctoring-ecs-sg"
      description = "Proctoring ECS SG"
      vpc_id      = module.prod_networking.vpc_ids["talliantprod_vpc"]
      tags        = {}
    }
    "talliantprod_alb_sg" = {
      name        = "talliantprod-alb-sg"
      description = "ALB SG for public HTTP access"
      vpc_id      = module.prod_networking.vpc_ids["talliantprod_vpc"]
    }
  }

  vpc_security_group_egress_rule = {
    "talliant_redis_prod_sg_sgr_0ac115df284770c84" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_redis_prod_sg"
      tags               = {}
    }
    "talliantprod_ecs_sg_sgr_06be140914dd2add9" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantprod_ecs_sg"
      tags               = {}
    }
    "talliant_prod_proctoring_ecs_sg_sgr_0006f0da8605dc443" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_proctoring_ecs_sg"
      tags               = {}
    }
    "talliantprod_alb_sg_sgr_0151d9298bdcef267" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantprod_alb_sg"
      tags               = {}
    }
    "talliantprod_alb_sg_sgr_0d59287a7c71c3475" = {
      ip_protocol        = "tcp"
      from_port          = 27017
      to_port            = 27017
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantprod_alb_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliant_redis_prod_sg_sgr_09d098c94fdb723c1" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_redis_prod_sg"
      tags               = {}
    }
    "talliant_redis_prod_sg_sgr_0837f412a6f2b208e" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv6          = "::/0"
      security_group_key = "talliant_redis_prod_sg"
      tags               = {}
    }
    "talliant_prod_proctoring_ecs_sg_sgr_08d2ddac84faef5db" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_proctoring_ecs_sg"
      tags               = {}
    }
    "talliant_prod_proctoring_ecs_sg_sgr_0f97bb256d9d6b201" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv6          = "::/0"
      security_group_key = "talliant_prod_proctoring_ecs_sg"
      tags               = {}
    }
    "talliantprod_alb_sg_sgr_013d2a5d126d7525a" = {
      ip_protocol          = "tcp"
      from_port            = 8001
      to_port              = 8001
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_049a703a3d4801e7b" = {
      ip_protocol          = "tcp"
      from_port            = 8004
      to_port              = 8004
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_0b0593aeb957bc679" = {
      ip_protocol          = "tcp"
      from_port            = 4173
      to_port              = 4173
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_02171222c6284b8be" = {
      ip_protocol          = "tcp"
      from_port            = 8002
      to_port              = 8002
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_00a169d90e1b6fd64" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantprod_alb_sg"
      tags               = {}
    }
    "talliantprod_alb_sg_sgr_090cdadb8ddbcd196" = {
      ip_protocol          = "tcp"
      from_port            = 5000
      to_port              = 5000
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_057a9eb16e6ce765a" = {
      ip_protocol          = "tcp"
      from_port            = 8007
      to_port              = 8007
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_0919e89d66b79cb83" = {
      ip_protocol          = "tcp"
      from_port            = 2049
      to_port              = 2049
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_093590928a874b482" = {
      ip_protocol          = "tcp"
      from_port            = 9000
      to_port              = 9000
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_04b1b9afda67070c3" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantprod_alb_sg"
      tags               = {}
    }
    "talliantprod_alb_sg_sgr_028b615c5a470461a" = {
      ip_protocol          = "tcp"
      from_port            = 8003
      to_port              = 8003
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
    "talliantprod_alb_sg_sgr_055d1f55cb4d29ff2" = {
      ip_protocol          = "tcp"
      from_port            = 8005
      to_port              = 8005
      security_group_key   = "talliantprod_alb_sg"
      referenced_group_key = "talliantprod_alb_sg"
      tags                 = {}
    }
  }
}

module "prod_security_groups" {
  source                          = "../../../modules/security_groups"
  adoption_approved               = var.adoption_approved
  security_group                  = local.security_group
  vpc_security_group_egress_rule  = local.vpc_security_group_egress_rule
  vpc_security_group_ingress_rule = local.vpc_security_group_ingress_rule
}

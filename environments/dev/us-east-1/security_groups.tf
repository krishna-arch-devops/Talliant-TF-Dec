locals {
  security_group = {
    "redis_dev_sg" = {
      name        = "redis-dev-sg"
      description = "allow redis from load balancer"
      vpc_id      = "vpc-070d1332bd3b91ba7"
    }
    "talliant_dev_proctoring_ecs_sg" = {
      name        = "talliant-dev-proctoring-ecs-sg"
      description = "proctoring-ecs-SG"
      vpc_id      = "vpc-070d1332bd3b91ba7"
      tags        = {}
    }
  }

  vpc_security_group_egress_rule = {
    "redis_dev_sg_sgr_0f7e99c794a6adec1" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "redis_dev_sg"
      tags               = {}
    }
    "talliant_dev_proctoring_ecs_sg_sgr_0259b447712935ae8" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_dev_proctoring_ecs_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "redis_dev_sg_sgr_06d3a71bea398110e" = {
      ip_protocol                  = "tcp"
      from_port                    = 6379
      to_port                      = 6379
      security_group_key           = "redis_dev_sg"
      referenced_security_group_id = "sg-044b5ece4909d7921"
      tags                         = {}
    }
    "talliant_dev_proctoring_ecs_sg_sgr_035bf3bbaf964531a" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv6          = "::/0"
      security_group_key = "talliant_dev_proctoring_ecs_sg"
      tags               = {}
    }
    "talliant_dev_proctoring_ecs_sg_sgr_0bc2f310fc05d34ab" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_dev_proctoring_ecs_sg"
      tags               = {}
    }
  }
}

module "dev_security_groups" {
  source                          = "../../../modules/security_groups"
  adoption_approved               = var.adoption_approved
  security_group                  = local.security_group
  vpc_security_group_egress_rule  = local.vpc_security_group_egress_rule
  vpc_security_group_ingress_rule = local.vpc_security_group_ingress_rule
}

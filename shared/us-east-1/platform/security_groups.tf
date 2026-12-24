locals {
  security_group = {
    "talliantqa_ecs_sg" = {
      name        = "talliantqa-ecs-sg"
      description = "ECS tasks security group"
      vpc_id      = "vpc-070d1332bd3b91ba7"
      tags        = { "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform" }
    }
  }

  vpc_security_group_egress_rule = {
    "talliantqa_ecs_sg_sgr_072930e863ec6a03f" = {
      ip_protocol        = "tcp"
      from_port          = 27015
      to_port            = 27017
      cidr_ipv4          = "192.168.248.0/21"
      security_group_key = "talliantqa_ecs_sg"
      tags               = {}
    }
    "talliantqa_ecs_sg_sgr_08200aeb792d56eaa" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantqa_ecs_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliantqa_ecs_sg_sgr_0dd919a01fccee1b4" = {
      ip_protocol          = "tcp"
      from_port            = 8004
      to_port              = 8004
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0faa3456f9c7c198d" = {
      ip_protocol          = "tcp"
      from_port            = 5000
      to_port              = 5000
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_09fcb7ceb7a2cbc59" = {
      ip_protocol          = "tcp"
      from_port            = 8003
      to_port              = 8003
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0db03760761ceb939" = {
      ip_protocol          = "tcp"
      from_port            = 8007
      to_port              = 8007
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0a167307696ed46e1" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_07ea00f7d8177d8f8" = {
      ip_protocol          = "tcp"
      from_port            = 4173
      to_port              = 4173
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0aaafc3eb19524b3f" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantqa_ecs_sg"
      tags               = {}
    }
    "talliantqa_ecs_sg_sgr_0c636178a84a385c8" = {
      ip_protocol          = "tcp"
      from_port            = 9000
      to_port              = 9000
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_02d282d182533e8ec" = {
      ip_protocol          = "tcp"
      from_port            = 8002
      to_port              = 8002
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0eea0675ebd49d3ef" = {
      ip_protocol          = "tcp"
      from_port            = 8005
      to_port              = 8005
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
    "talliantqa_ecs_sg_sgr_0c6be4e8b850fe17a" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantqa_ecs_sg"
      tags               = {}
    }
    "talliantqa_ecs_sg_sgr_0562819ceb2eeac5b" = {
      ip_protocol        = "tcp"
      from_port          = 27015
      to_port            = 27017
      cidr_ipv4          = "192.168.248.0/21"
      security_group_key = "talliantqa_ecs_sg"
      tags               = {}
    }
    "talliantqa_ecs_sg_sgr_0037b29cfd82a7159" = {
      ip_protocol          = "tcp"
      from_port            = 8001
      to_port              = 8001
      security_group_key   = "talliantqa_ecs_sg"
      referenced_group_key = "talliantqa_ecs_sg"
      tags                 = {}
    }
  }
}

module "shared_security_groups" {
  source                          = "../../../modules/security_groups"
  adoption_approved               = var.adoption_approved
  security_group                  = local.security_group
  vpc_security_group_egress_rule  = local.vpc_security_group_egress_rule
  vpc_security_group_ingress_rule = local.vpc_security_group_ingress_rule
}

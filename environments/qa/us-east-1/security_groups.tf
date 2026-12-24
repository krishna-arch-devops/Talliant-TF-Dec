locals {
  security_group = {
    "talliant_qa_proctoring_ecs_sg" = {
      name        = "talliant-qa-proctoring-ecs-sg"
      description = "Created in ECS Console"
      vpc_id      = "vpc-070d1332bd3b91ba7"
      tags        = {}
    }
  }

  vpc_security_group_egress_rule = {
    "talliant_qa_proctoring_ecs_sg_sgr_0f03fee170ed7fc00" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_proctoring_ecs_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliant_qa_proctoring_ecs_sg_sgr_04ab33d619f46f291" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_proctoring_ecs_sg"
      tags               = {}
    }
    "talliant_qa_proctoring_ecs_sg_sgr_0868a2b50c33919a1" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv6          = "::/0"
      security_group_key = "talliant_qa_proctoring_ecs_sg"
      tags               = {}
    }
  }
}

module "qa_security_groups" {
  source                          = "../../../modules/security_groups"
  adoption_approved               = var.adoption_approved
  security_group                  = local.security_group
  vpc_security_group_egress_rule  = local.vpc_security_group_egress_rule
  vpc_security_group_ingress_rule = local.vpc_security_group_ingress_rule
}

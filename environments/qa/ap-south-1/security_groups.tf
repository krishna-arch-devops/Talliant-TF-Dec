locals {
  security_group = {
    "talliant_qa_ui_ecs_sg" = {
      name        = "talliant-qa-ui-ecs-sg"
      description = "Allow src alb and outbound to all"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = { "Name" = "ui-qa" }
    }
    "talliant_qa_redis_sg" = {
      name        = "talliant-qa-redis-sg"
      description = "Redis SG - QA"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = { "Name" = "redis-qa" }
    }
    "talliant_qa_ui_alb_sg" = {
      name        = "talliant-qa-ui-alb-sg"
      description = "QA - ALB SG"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = { "env" = "qa" }
    }
    "talliant_qa_livekit_ecs_sg" = {
      name        = "talliant-qa-livekit-ecs-sg"
      description = "high ports for LikeKit ECS"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_qa_nlb_sg" = {
      name        = "talliant-qa-nlb-sg"
      description = "SG for QA NLB Talliant LiveKit"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_qa_egress_recorder_sg" = {
      name        = "talliant-qa-egress-recorder-sg"
      description = "SG for egress recorder"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_qa_agent_sg" = {
      name        = "talliant-qa-agent-sg"
      description = "agent SG - QA"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
  }

  vpc_security_group_egress_rule = {
    "talliant_qa_ui_ecs_sg_sgr_0b000d7af9831c020" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_ui_ecs_sg"
      tags               = {}
    }
    "talliant_qa_redis_sg_sgr_0ccd485ffd188bb4b" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_redis_sg"
      tags               = {}
    }
    "talliant_qa_redis_sg_sgr_07002e456ac7a1659" = {
      ip_protocol        = "udp"
      from_port          = 53
      to_port            = 53
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_redis_sg"
      tags               = {}
    }
    "talliant_qa_redis_sg_sgr_0c9e6f1fa2c37bcdb" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_qa_redis_sg"
      referenced_group_key = "talliant_qa_agent_sg"
      tags                 = {}
    }
    "talliant_qa_redis_sg_sgr_074656e21eab3dd5d" = {
      ip_protocol        = "tcp"
      from_port          = 53
      to_port            = 53
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_redis_sg"
      tags               = {}
    }
    "talliant_qa_ui_alb_sg_sgr_05a939894ce63eba8" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_ui_alb_sg"
      tags               = {}
    }
    "talliant_qa_livekit_ecs_sg_sgr_0330be6853957e06f" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_livekit_ecs_sg"
      tags               = {}
    }
    "talliant_qa_nlb_sg_sgr_06e7fe6505e71ac98" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_nlb_sg"
      tags               = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_029262e4341e1bccd" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_egress_recorder_sg"
      tags               = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_0b25ca46d7536fe62" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_qa_egress_recorder_sg"
      referenced_group_key = "talliant_qa_redis_sg"
      tags                 = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_0df0fa676295a7c7b" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_egress_recorder_sg"
      tags               = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_0d65f2580727e5876" = {
      ip_protocol          = "tcp"
      from_port            = 7880
      to_port              = 7880
      security_group_key   = "talliant_qa_egress_recorder_sg"
      referenced_group_key = "talliant_qa_livekit_ecs_sg"
      tags                 = {}
    }
    "talliant_qa_agent_sg_sgr_00bdc1ee92245ce65" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_qa_agent_sg"
      referenced_group_key = "talliant_qa_redis_sg"
      tags                 = {}
    }
    "talliant_qa_agent_sg_sgr_00a1095392967be9b" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_agent_sg"
      tags               = {}
    }
    "talliant_qa_agent_sg_sgr_0caafc1ae63d9661e" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_agent_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliant_qa_ui_ecs_sg_sgr_065019b4d055697dd" = {
      ip_protocol          = "tcp"
      from_port            = 80
      to_port              = 80
      security_group_key   = "talliant_qa_ui_ecs_sg"
      referenced_group_key = "talliant_qa_ui_alb_sg"
      tags                 = {}
    }
    "talliant_qa_redis_sg_sgr_06d85944e3062a975" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_redis_sg"
      tags               = {}
    }
    "talliant_qa_ui_alb_sg_sgr_05180a77d1f704596" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_ui_alb_sg"
      tags               = {}
    }
    "talliant_qa_ui_alb_sg_sgr_068c4cf2fc643896c" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_ui_alb_sg"
      tags               = {}
    }
    "talliant_qa_ui_alb_sg_sgr_0b1d154368ec3731d" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_ui_alb_sg"
      tags               = {}
    }
    "talliant_qa_livekit_ecs_sg_sgr_0149c6b40cb9a9989" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_livekit_ecs_sg"
      tags               = {}
    }
    "talliant_qa_livekit_ecs_sg_sgr_0f97dfa472698b892" = {
      ip_protocol        = "tcp"
      from_port          = 3478
      to_port            = 3478
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_livekit_ecs_sg"
      tags               = {}
    }
    "talliant_qa_livekit_ecs_sg_sgr_0e07e5b5967bb697d" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_livekit_ecs_sg"
      tags               = {}
    }
    "talliant_qa_livekit_ecs_sg_sgr_04b13d2e3c21c0cc1" = {
      ip_protocol        = "tcp"
      from_port          = 7881
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_livekit_ecs_sg"
      tags               = {}
    }
    "talliant_qa_nlb_sg_sgr_0a592c5c2abbeff93" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      description        = "All Traffic - Harden later"
      security_group_key = "talliant_qa_nlb_sg"
      tags               = {}
    }
    "talliant_qa_nlb_sg_sgr_0d33985656810c44d" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      description        = "High ports UDP - 50000 60000"
      security_group_key = "talliant_qa_nlb_sg"
      tags               = {}
    }
    "talliant_qa_nlb_sg_sgr_0851eda8094a9801a" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      description        = "TCP 7880 7881"
      security_group_key = "talliant_qa_nlb_sg"
      tags               = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_0cd1c6ea55681075f" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_qa_egress_recorder_sg"
      referenced_group_key = "talliant_qa_egress_recorder_sg"
      tags                 = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_050bf78fc0de5d858" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      description        = "source should be ALB - Will add this later "
      security_group_key = "talliant_qa_egress_recorder_sg"
      tags               = {}
    }
    "talliant_qa_egress_recorder_sg_sgr_0fd044106a1c791a1" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_egress_recorder_sg"
      tags               = {}
    }
    "talliant_qa_agent_sg_sgr_091683720d18a5f98" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_qa_agent_sg"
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

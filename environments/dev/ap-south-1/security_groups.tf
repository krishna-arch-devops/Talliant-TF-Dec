locals {
  security_group = {
    "talliant_interview_recorder_egress_develop_sg" = {
      name        = "talliant-interview-recorder-egress-develop-sg"
      description = "Created in ECS Console"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "redis_develop_sg" = {
      name        = "redis-develop-sg"
      description = "Created in ECS Console"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group" = {
      name        = "talliant-develop-livekit-interview-nlb-security-group"
      description = "talliant-develop-livekit-interview-nlb-sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_develop_livekit_interview_nlb_sg" = {
      name        = "talliant-develop-livekit-interview-nlb-sg"
      description = "talliant-develop-livekit-interview-nlb-sg"
      vpc_id      = "vpc-0430840e009b6ac83"
      tags        = { "Name" = "REVIEW THIS" }
    }
    "livekit_ui_develop_sg" = {
      name        = "livekit-ui-develop-sg"
      description = "livekit-ui-develop-sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_develop_livekit_interview_ecs_security_group" = {
      name        = "talliant-develop-livekit-interview-ecs-security-group"
      description = "sg for ecs  from nlb sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliantweb_dev_sg" = {
      name        = "Talliantweb-dev-sg"
      description = "Created in ECS Console"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "talliant_develop_livekit_agent_security_group" = {
      name        = "talliant-develop-livekit-agent-security-group"
      description = "talliant-develop-livekit-agent-security-group"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
  }

  vpc_security_group_egress_rule = {
    "talliant_interview_recorder_egress_develop_sg_sgr_06bd5e5a21db3dce1" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_interview_recorder_egress_develop_sg"
      tags               = {}
    }
    "redis_develop_sg_sgr_0aa92bda5b5dfdbaf" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "redis_develop_sg"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group_sgr_0b167b3734e8eb21e" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_sg_sgr_06b907cd29ad9b4a4" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_sg"
      tags               = {}
    }
    "livekit_ui_develop_sg_sgr_0818e0fbb73ce6cc3" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_ui_develop_sg"
      tags               = {}
    }
    "talliant_develop_livekit_interview_ecs_security_group_sgr_0b8f24be0e94bc061" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_ecs_security_group"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_0b7122b26e5186146" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliant_develop_livekit_agent_security_group_sgr_0cf140a912466262b" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_agent_security_group"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliant_interview_recorder_egress_develop_sg_sgr_05647b264afe10c25" = {
      ip_protocol                  = "-1"
      security_group_key           = "talliant_interview_recorder_egress_develop_sg"
      referenced_security_group_id = "sg-0a0c8d095003065ae"
      tags                         = {}
    }
    "redis_develop_sg_sgr_0d3c0bc414ba72d4b" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "redis_develop_sg"
      tags               = {}
    }
    "redis_develop_sg_sgr_085675cc933116d74" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv6          = "::/0"
      security_group_key = "redis_develop_sg"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group_sgr_09b386d2e905ede1f" = {
      ip_protocol        = "tcp"
      from_port          = 7881
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group_sgr_0f7b175f616f84914" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group_sgr_0e86593716fa8063c" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_security_group_sgr_05f28ec75df816de1" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_sg_sgr_0af99b0424b72ed53" = {
      ip_protocol        = "tcp"
      from_port          = 7881
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_sg"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_sg_sgr_0b190450d0498b3eb" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_sg"
      tags               = {}
    }
    "talliant_develop_livekit_interview_nlb_sg_sgr_09aafa0f2809443ab" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_nlb_sg"
      tags               = {}
    }
    "livekit_ui_develop_sg_sgr_0e66ba489db8e8f00" = {
      ip_protocol                  = "tcp"
      from_port                    = 80
      to_port                      = 80
      security_group_key           = "livekit_ui_develop_sg"
      referenced_security_group_id = "sg-0b0ef8888fdfdb535"
      tags                         = {}
    }
    "talliant_develop_livekit_interview_ecs_security_group_sgr_0a9461152c0f88256" = {
      ip_protocol          = "udp"
      from_port            = 50000
      to_port              = 60000
      security_group_key   = "talliant_develop_livekit_interview_ecs_security_group"
      referenced_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags                 = {}
    }
    "talliant_develop_livekit_interview_ecs_security_group_sgr_08c9d03794f9c72a7" = {
      ip_protocol          = "tcp"
      from_port            = 7880
      to_port              = 7881
      security_group_key   = "talliant_develop_livekit_interview_ecs_security_group"
      referenced_group_key = "talliant_develop_livekit_interview_nlb_security_group"
      tags                 = {}
    }
    "talliant_develop_livekit_interview_ecs_security_group_sgr_09e56919113d69ac2" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_develop_livekit_interview_ecs_security_group"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_0b596732357c4aace" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_053a2741e25c572c9" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv6          = "::/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_0f6546d68577c22bf" = {
      ip_protocol        = "tcp"
      from_port          = 3000
      to_port            = 3000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_01d31a5b0dafc94df" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv6          = "::/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliantweb_dev_sg_sgr_02b37b80b28ce76e1" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_dev_sg"
      tags               = {}
    }
    "talliant_develop_livekit_agent_security_group_sgr_04fcc58ca998b7995" = {
      ip_protocol          = "-1"
      security_group_key   = "talliant_develop_livekit_agent_security_group"
      referenced_group_key = "talliant_develop_livekit_interview_ecs_security_group"
      tags                 = {}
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

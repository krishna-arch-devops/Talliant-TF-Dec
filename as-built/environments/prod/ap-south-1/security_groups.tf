locals {
  security_group = {
    "talliant_prod_agent_sg" = {
      name        = "talliant-prod-agent-sg"
      description = "Prod Agent SG"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_chatbot_ecs_sg" = {
      name        = "talliant-prod-chatbot-ecs-sg"
      description = "prod chatbot-ecs-sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_ui_alb_sg" = {
      name        = "talliant-PROD-ui-alb-sg"
      description = "Prod UI ALB SG"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_nlb_sg" = {
      name        = "talliant-PROD-nlb-sg"
      description = "Prod NLB for Livekit Server"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_livekit_sg" = {
      name        = "talliant-PROD-livekit-sg"
      description = "LiveKit - Prod SG"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_sg" = {
      name        = "Talliant-prod-sg"
      description = "Created in ECS Console"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "talliant_prod_chatbot_alb_sg" = {
      name        = "talliant-prod-chatbot-alb-sg"
      description = "chatbot SG Prod"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_egress_recorder_sg" = {
      name        = "talliant-prod-egress-recorder-sg"
      description = "egress-recorder-sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_prod_redis_sg" = {
      name        = "talliant-PROD-redis-sg"
      description = "Talliant Prod Redis SG"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = { "Name" = "Prod-redis" }
    }
  }

  vpc_security_group_egress_rule = {
    "talliant_prod_agent_sg_sgr_02c6d01119a6acc94" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      description        = "Redis SG"
      security_group_key = "talliant_prod_agent_sg"
      tags               = {}
    }
    "talliant_prod_agent_sg_sgr_0254129ab42d12191" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_agent_sg"
      tags               = {}
    }
    "talliant_prod_agent_sg_sgr_0a38424d325eaca59" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_agent_sg"
      tags               = {}
    }
    "talliant_prod_chatbot_ecs_sg_sgr_05a6dddc6928e9530" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_chatbot_ecs_sg"
      tags               = {}
    }
    "talliant_prod_ui_alb_sg_sgr_05fe2aaf8621db7e3" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_ui_alb_sg"
      tags               = {}
    }
    "talliant_prod_nlb_sg_sgr_0c361ad261b1f2180" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_nlb_sg"
      tags               = {}
    }
    "talliant_prod_livekit_sg_sgr_0db5514bff5246443" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_livekit_sg"
      tags               = {}
    }
    "talliant_prod_sg_sgr_0ed35bfdeffe81124" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_sg"
      tags               = {}
    }
    "talliant_prod_chatbot_alb_sg_sgr_027504bd5f147211f" = {
      ip_protocol        = "tcp"
      from_port          = 8000
      to_port            = 8000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_chatbot_alb_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_093eaf13e6d06f61e" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      description        = "LiveKit ECS SG"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_0253c9ff1b2eab49b" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      description        = "Redis"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_05ed32afb49375a65" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_0772a48c7db22eb98" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_redis_sg_sgr_0d351cf32037914fa" = {
      ip_protocol        = "udp"
      from_port          = 53
      to_port            = 53
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_redis_sg"
      tags               = {}
    }
    "talliant_prod_redis_sg_sgr_03b8d076057801c2c" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_prod_redis_sg"
      referenced_group_key = "talliant_prod_agent_sg"
      tags                 = {}
    }
    "talliant_prod_redis_sg_sgr_0ff0babc9f5609221" = {
      ip_protocol        = "tcp"
      from_port          = 53
      to_port            = 53
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_redis_sg"
      tags               = {}
    }
    "talliant_prod_redis_sg_sgr_0be1bf6edd687e4e2" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_redis_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "talliant_prod_agent_sg_sgr_0709cd697f324c62b" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_agent_sg"
      tags               = {}
    }
    "talliant_prod_chatbot_ecs_sg_sgr_0a7cd7278180de47d" = {
      ip_protocol                  = "tcp"
      from_port                    = 6379
      to_port                      = 6379
      security_group_key           = "talliant_prod_chatbot_ecs_sg"
      referenced_security_group_id = "sg-08f7cca8abd145456"
      tags                         = {}
    }
    "talliant_prod_chatbot_ecs_sg_sgr_021aa8acd7e13133c" = {
      ip_protocol        = "tcp"
      from_port          = 8000
      to_port            = 8000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_chatbot_ecs_sg"
      tags               = {}
    }
    "talliant_prod_ui_alb_sg_sgr_0a067367f3cf4bd9c" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_ui_alb_sg"
      tags               = {}
    }
    "talliant_prod_ui_alb_sg_sgr_0771521b1cb820667" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_ui_alb_sg"
      tags               = {}
    }
    "talliant_prod_ui_alb_sg_sgr_09f7344f944085947" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_ui_alb_sg"
      tags               = {}
    }
    "talliant_prod_nlb_sg_sgr_083248419c88028be" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_nlb_sg"
      tags               = {}
    }
    "talliant_prod_nlb_sg_sgr_0ea69d0ae4727b736" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_nlb_sg"
      tags               = {}
    }
    "talliant_prod_nlb_sg_sgr_0391c51ea0f84255e" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_nlb_sg"
      tags               = {}
    }
    "talliant_prod_livekit_sg_sgr_07cb15f6c4966f18e" = {
      ip_protocol        = "tcp"
      from_port          = 3478
      to_port            = 3478
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_livekit_sg"
      tags               = {}
    }
    "talliant_prod_livekit_sg_sgr_02d7d990a5e37d63c" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_livekit_sg"
      tags               = {}
    }
    "talliant_prod_livekit_sg_sgr_014e5b11e96efdbb1" = {
      ip_protocol        = "tcp"
      from_port          = 7881
      to_port            = 7881
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_livekit_sg"
      tags               = {}
    }
    "talliant_prod_livekit_sg_sgr_0c3e9f2b0e8527545" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_livekit_sg"
      tags               = {}
    }
    "talliant_prod_sg_sgr_0b4418eb9c4a13515" = {
      ip_protocol          = "tcp"
      from_port            = 3000
      to_port              = 3000
      security_group_key   = "talliant_prod_sg"
      referenced_group_key = "talliant_prod_ui_alb_sg"
      tags                 = {}
    }
    "talliant_prod_sg_sgr_08cabf03cbc93e40e" = {
      ip_protocol        = "tcp"
      from_port          = 3000
      to_port            = 3000
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "talliant_prod_sg"
      tags               = {}
    }
    "talliant_prod_sg_sgr_03dd16d7f91391ae8" = {
      ip_protocol          = "tcp"
      from_port            = 8000
      to_port              = 8000
      security_group_key   = "talliant_prod_sg"
      referenced_group_key = "talliant_prod_ui_alb_sg"
      tags                 = {}
    }
    "talliant_prod_sg_sgr_0a413c3d304b49f4d" = {
      ip_protocol                  = "tcp"
      from_port                    = 22
      to_port                      = 22
      security_group_key           = "talliant_prod_sg"
      referenced_security_group_id = "sg-0046c75b43d28990f"
      tags                         = {}
    }
    "talliant_prod_sg_sgr_0d103eb7fed06a621" = {
      ip_protocol        = "tcp"
      from_port          = 8000
      to_port            = 8000
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "talliant_prod_sg"
      tags               = {}
    }
    "talliant_prod_sg_sgr_067d14ccc886322ab" = {
      ip_protocol                  = "tcp"
      from_port                    = 3306
      to_port                      = 3306
      security_group_key           = "talliant_prod_sg"
      referenced_security_group_id = "sg-0f4dcd440110bec7e"
      tags                         = {}
    }
    "talliant_prod_chatbot_alb_sg_sgr_0b99f06b877dd3681" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_chatbot_alb_sg"
      tags               = {}
    }
    "talliant_prod_chatbot_alb_sg_sgr_07f979bdf6c4e3067" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_chatbot_alb_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_040775845bff42fbb" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_0abe90ea3ff963bc8" = {
      ip_protocol          = "tcp"
      from_port            = 6379
      to_port              = 6379
      security_group_key   = "talliant_prod_egress_recorder_sg"
      referenced_group_key = "talliant_prod_egress_recorder_sg"
      tags                 = {}
    }
    "talliant_prod_egress_recorder_sg_sgr_0453908492317512a" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_egress_recorder_sg"
      tags               = {}
    }
    "talliant_prod_redis_sg_sgr_0707e05373ed8ede4" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_prod_redis_sg"
      tags               = {}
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

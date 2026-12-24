locals {
  security_group = {
    "livekit_sg" = {
      name        = "livekit-sg"
      description = "livekitserver"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "kokoro_tts_dev" = {
      name        = "kokoro-tts-dev"
      description = "Created for kokoro tts dev"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "talliantweb_db_sg" = {
      name        = "Talliantweb-db-sg"
      description = "Created by RDS management console"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "redis_chatbot_sg" = {
      name        = "redis-chatbot-sg"
      description = "allow 6379 from ALB security group"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "talliant_kokoro_tts_dev_service_sg" = {
      name        = "talliant-kokoro-tts-dev-service-sg"
      description = "talliant-kokoro-security group"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
      tags        = {}
    }
    "talliantweb_sg_db" = {
      name        = "Talliantweb-sg-db"
      description = "allow ssh"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
    "livekit_ui_develop_alb_sg" = {
      name        = "livekit-ui-develop-alb-sg"
      description = "livekit-ui-develop-alb-sg"
      vpc_id      = "vpc-0f5d6b1335ff6e372"
    }
  }

  vpc_security_group_egress_rule = {
    "livekit_sg_sgr_04a695d7c4ff922c1" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "kokoro_tts_dev_sgr_0f7d6b0b95b2cf7b6" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "kokoro_tts_dev"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_0f7a59217b2e372cf" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "redis_chatbot_sg_sgr_0d54fa9368b32814b" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "redis_chatbot_sg"
      tags               = {}
    }
    "talliant_kokoro_tts_dev_service_sg_sgr_0a0a756094321d2ef" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_kokoro_tts_dev_service_sg"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_0cec0ddebda091362" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "livekit_ui_develop_alb_sg_sgr_0ac7f3fa4b038530f" = {
      ip_protocol        = "-1"
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_ui_develop_alb_sg"
      tags               = {}
    }
  }

  vpc_security_group_ingress_rule = {
    "livekit_sg_sgr_03022e5940a523a8f" = {
      ip_protocol          = "tcp"
      from_port            = 3306
      to_port              = 3306
      security_group_key   = "livekit_sg"
      referenced_group_key = "talliantweb_sg_db"
      tags                 = {}
    }
    "livekit_sg_sgr_0ceb3d15d0d8fd68c" = {
      ip_protocol        = "tcp"
      from_port          = 22
      to_port            = 22
      cidr_ipv4          = "14.195.146.6/32"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_052ff3b0a40b0377c" = {
      ip_protocol        = "tcp"
      from_port          = 22
      to_port            = 22
      cidr_ipv4          = "192.168.10.0/24"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_0ef91be0819ba6373" = {
      ip_protocol        = "udp"
      from_port          = 50000
      to_port            = 60000
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_0d602a96cda97bd9d" = {
      ip_protocol        = "udp"
      from_port          = 3478
      to_port            = 3478
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_0661ac7540777490e" = {
      ip_protocol        = "tcp"
      from_port          = 22
      to_port            = 22
      cidr_ipv4          = "192.168.116.0/24"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_0c384f412caa906bc" = {
      ip_protocol        = "tcp"
      from_port          = 22
      to_port            = 22
      cidr_ipv4          = "192.168.2.0/24"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_0bd66339321585a84" = {
      ip_protocol        = "icmp"
      from_port          = -1
      to_port            = -1
      cidr_ipv4          = "192.168.116.0/24"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_01097d7d4488676c4" = {
      ip_protocol        = "tcp"
      from_port          = 7881
      to_port            = 7881
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_09ee29eded9a41183" = {
      ip_protocol        = "tcp"
      from_port          = 7882
      to_port            = 7882
      cidr_ipv4          = "14.195.146.6/32"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "livekit_sg_sgr_03a1b5ef13ab33a22" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_sg"
      tags               = {}
    }
    "kokoro_tts_dev_sgr_0beec16d9f777a3c0" = {
      ip_protocol          = "tcp"
      from_port            = 2049
      to_port              = 2049
      security_group_key   = "kokoro_tts_dev"
      referenced_group_key = "kokoro_tts_dev"
      tags                 = {}
    }
    "kokoro_tts_dev_sgr_0f4e86645581a3770" = {
      ip_protocol        = "tcp"
      from_port          = 8005
      to_port            = 8005
      cidr_ipv6          = "::/0"
      security_group_key = "kokoro_tts_dev"
      tags               = {}
    }
    "kokoro_tts_dev_sgr_0cb3aa3272e2785b4" = {
      ip_protocol        = "tcp"
      from_port          = 8005
      to_port            = 8005
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "kokoro_tts_dev"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_0526aa6b7ab212d34" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.110.0/24"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_0051340fca9b9a730" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "14.195.146.6/32"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_01be8eb4bb3f4b9a9" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_066ca0d5263c49088" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.10.0/24"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_0b3cd82b8c4863a81" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.2.0/24"
      security_group_key = "talliantweb_db_sg"
      tags               = {}
    }
    "talliantweb_db_sg_sgr_09b6d914a70379f98" = {
      ip_protocol                  = "tcp"
      from_port                    = 3306
      to_port                      = 3306
      security_group_key           = "talliantweb_db_sg"
      referenced_security_group_id = "sg-02753902c14efe32c"
      tags                         = {}
    }
    "redis_chatbot_sg_sgr_04c50ddce4db5dd7c" = {
      ip_protocol                  = "tcp"
      from_port                    = 6379
      to_port                      = 6379
      security_group_key           = "redis_chatbot_sg"
      referenced_security_group_id = "sg-0fc3d293267e8d478"
      tags                         = {}
    }
    "redis_chatbot_sg_sgr_07bdb16ccf4b64f66" = {
      ip_protocol        = "tcp"
      from_port          = 6379
      to_port            = 6379
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "redis_chatbot_sg"
      tags               = {}
    }
    "talliant_kokoro_tts_dev_service_sg_sgr_096de9f4c7a47f44b" = {
      ip_protocol        = "tcp"
      from_port          = 8005
      to_port            = 8005
      cidr_ipv6          = "::/0"
      security_group_key = "talliant_kokoro_tts_dev_service_sg"
      tags               = {}
    }
    "talliant_kokoro_tts_dev_service_sg_sgr_07a795f73c70e5dc8" = {
      ip_protocol        = "tcp"
      from_port          = 8005
      to_port            = 8005
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "talliant_kokoro_tts_dev_service_sg"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_0e78af45025784974" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "10.0.0.0/16"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_06bff4627b3e2340a" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.10.0/24"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_02d21eed66dfa6e47" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.116.0/24"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_0e7ef2949420b9e3a" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.110.0/24"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_0270ba2049b8608a0" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "14.195.146.6/32"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_04a5c5822df6b7ed5" = {
      ip_protocol        = "tcp"
      from_port          = 3306
      to_port            = 3306
      cidr_ipv4          = "192.168.2.0/24"
      security_group_key = "talliantweb_sg_db"
      tags               = {}
    }
    "talliantweb_sg_db_sgr_04e05f8341babd1f5" = {
      ip_protocol          = "tcp"
      from_port            = 22
      to_port              = 22
      security_group_key   = "talliantweb_sg_db"
      referenced_group_key = "livekit_sg"
      tags                 = {}
    }
    "livekit_ui_develop_alb_sg_sgr_07722e9f459563784" = {
      ip_protocol        = "tcp"
      from_port          = 80
      to_port            = 80
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_ui_develop_alb_sg"
      tags               = {}
    }
    "livekit_ui_develop_alb_sg_sgr_08080bbb10b730b51" = {
      ip_protocol        = "tcp"
      from_port          = 7880
      to_port            = 7880
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_ui_develop_alb_sg"
      tags               = {}
    }
    "livekit_ui_develop_alb_sg_sgr_0f2d4d409b43a8c98" = {
      ip_protocol        = "tcp"
      from_port          = 443
      to_port            = 443
      cidr_ipv4          = "0.0.0.0/0"
      security_group_key = "livekit_ui_develop_alb_sg"
      tags               = {}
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

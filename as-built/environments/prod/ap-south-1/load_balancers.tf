locals {
  lb = {
    "talliant_prod_livekit_nlb" = {
      name                             = "talliant-prod-livekit-nlb"
      load_balancer_type               = "network"
      ip_address_type                  = "ipv4"
      security_groups                  = [module.prod_security_groups.security_group_ids["talliant_prod_nlb_sg"]]
      internal                         = false
      subnets                          = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
      enable_deletion_protection       = false
      enable_cross_zone_load_balancing = false
    }
    "talliant_prod_ui_alb" = {
      name                       = "talliant-prod-ui-alb"
      load_balancer_type         = "application"
      ip_address_type            = "ipv4"
      security_groups            = [module.prod_security_groups.security_group_ids["talliant_prod_ui_alb_sg"]]
      internal                   = false
      subnets                    = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
      idle_timeout               = 60
      enable_deletion_protection = false
      drop_invalid_header_fields = false
      enable_http2               = true
    }
  }

  lb_listener = {
    "talliant_prod_livekit_nlb_50000" = {
      load_balancer_key = "talliant_prod_livekit_nlb"
      port              = 50000
      protocol          = "UDP"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_nlb_50000_udp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_livekit_nlb_7880" = {
      load_balancer_key = "talliant_prod_livekit_nlb"
      port              = 7880
      protocol          = "TCP"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_livekit_nlb_7880"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_livekit_nlb_7881" = {
      load_balancer_key = "talliant_prod_livekit_nlb"
      port              = 7881
      protocol          = "TCP"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_livekit_nlb_7881"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_livekit_nlb_443" = {
      load_balancer_key = "talliant_prod_livekit_nlb"
      port              = 443
      protocol          = "TLS"
      ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
      certificate_arn   = "arn:aws:acm:ap-south-1:${local.aws_account_id}:certificate/fd8b12f3-bfb5-4ab6-9cde-e9ea0712a3d5"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_livekit_nlb_7880"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_ui_alb_80" = {
      load_balancer_key = "talliant_prod_ui_alb"
      port              = 80
      protocol          = "HTTP"
      default_action = [
        {
          type  = "redirect"
          order = 1
          redirect = [
            {
              protocol    = "HTTPS"
              port        = "443"
              host        = "#{host}"
              path        = "/#{path}"
              query       = "#{query}"
              status_code = "HTTP_301"
            },
          ]
        },
      ]
    }
    "talliant_prod_ui_alb_443" = {
      load_balancer_key = "talliant_prod_ui_alb"
      port              = 443
      protocol          = "HTTPS"
      ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
      certificate_arn   = "arn:aws:acm:ap-south-1:${local.aws_account_id}:certificate/fd8b12f3-bfb5-4ab6-9cde-e9ea0712a3d5"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_ui_alb"
                  weight           = 1
                },
              ]
              stickiness = [
                {
                  enabled  = false
                  duration = 3600
                },
              ]
            },
          ]
        },
      ]
    }
  }

  lb_listener_rule = {
    "talliant_prod_ui_alb_443_1" = {
      listener_key = "talliant_prod_ui_alb_443"
      priority     = 1
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliantweb_prod_tg"
                  weight           = 1
                },
              ]
              stickiness = [
                {
                  enabled  = false
                  duration = 3600
                },
              ]
            },
          ]
        },
      ]
      condition = [
        {
          host_header = [
            {
              values = ["talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliant_prod_ui_alb_443_2" = {
      listener_key = "talliant_prod_ui_alb_443"
      priority     = 2
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:ap-south-1:${local.aws_account_id}:targetgroup/Talliantweb-api-port-tg/2ca92a5d9c1c7f7d"
                  weight = 1
                },
              ]
              stickiness = [
                {
                  enabled  = false
                  duration = 3600
                },
              ]
            },
          ]
        },
      ]
      condition = [
        {
          host_header = [
            {
              values = ["api.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliant_prod_ui_alb_443_3" = {
      listener_key = "talliant_prod_ui_alb_443"
      priority     = 3
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_prod_chatbot_tg"
                  weight           = 1
                },
              ]
              stickiness = [
                {
                  enabled  = false
                  duration = 3600
                },
              ]
            },
          ]
        },
      ]
      condition = [
        {
          host_header = [
            {
              values = ["chatbot.talliant.ai"]
            },
          ]
        },
      ]
    }
  }

  lb_target_group = {
    "talliantweb_prod_tg" = {
      name             = "Talliantweb-prod-tg"
      port             = 3000
      protocol         = "HTTP"
      vpc_id           = "vpc-0f5d6b1335ff6e372"
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_nlb_50000_udp" = {
      name            = "talliant-PROD-nlb-50000-UDP"
      port            = 50000
      protocol        = "UDP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "7880"
          interval            = 10
          timeout             = 5
          healthy_threshold   = 2
          unhealthy_threshold = 5
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_ui_alb" = {
      name             = "talliant-PROD-ui-alb"
      port             = 80
      protocol         = "HTTP"
      vpc_id           = "vpc-0f5d6b1335ff6e372"
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_chatbot_tg" = {
      name             = "talliant-prod-chatbot-tg"
      port             = 8000
      protocol         = "HTTP"
      vpc_id           = "vpc-0f5d6b1335ff6e372"
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/health"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_livekit_nlb_7880" = {
      name            = "talliant-prod-livekit-nlb-7880"
      port            = 7880
      protocol        = "TCP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "traffic-port"
          interval            = 10
          timeout             = 10
          healthy_threshold   = 2
          unhealthy_threshold = 5
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_livekit_nlb_7881" = {
      name            = "talliant-prod-livekit-nlb-7881"
      port            = 7881
      protocol        = "TCP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "traffic-port"
          interval            = 30
          timeout             = 10
          healthy_threshold   = 5
          unhealthy_threshold = 2
        },
      ]
      deregistration_delay = 300
    }
    "talliant_prod_nlb_443_tcp" = {
      name            = "talliant-prod-nlb-443-tcp"
      port            = 7880
      protocol        = "TCP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "traffic-port"
          interval            = 30
          timeout             = 10
          healthy_threshold   = 5
          unhealthy_threshold = 2
        },
      ]
      deregistration_delay = 300
    }
  }
}

module "prod_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb                = local.lb
  lb_listener       = local.lb_listener
  lb_listener_rule  = local.lb_listener_rule
  lb_target_group   = local.lb_target_group
}

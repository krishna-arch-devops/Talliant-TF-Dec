locals {
  lb = {
    "develop_livekit_interview_nlb" = {
      name                             = "develop-livekit-interview-nlb"
      load_balancer_type               = "network"
      ip_address_type                  = "ipv4"
      security_groups                  = [module.dev_security_groups.security_group_ids["talliant_develop_livekit_interview_nlb_security_group"]]
      internal                         = false
      subnets                          = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
      enable_deletion_protection       = false
      enable_cross_zone_load_balancing = false
    }
    "livekit_develop_alb" = {
      name                       = "livekit-develop-alb"
      load_balancer_type         = "application"
      ip_address_type            = "ipv4"
      security_groups            = ["sg-0b0ef8888fdfdb535"]
      internal                   = false
      subnets                    = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
      idle_timeout               = 60
      enable_deletion_protection = false
      drop_invalid_header_fields = false
      enable_http2               = true
    }
  }

  lb_listener = {
    "develop_livekit_interview_nlb_50000" = {
      load_balancer_key = "develop_livekit_interview_nlb"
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
                  target_group_key = "develop_livekit_interview_udp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "develop_livekit_interview_nlb_7880" = {
      load_balancer_key = "develop_livekit_interview_nlb"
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
                  target_group_key = "develop_livekit_interview_7880"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "develop_livekit_interview_nlb_443" = {
      load_balancer_key = "develop_livekit_interview_nlb"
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
                  target_group_key = "develop_livekit_interview_7880"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "develop_livekit_interview_nlb_7881" = {
      load_balancer_key = "develop_livekit_interview_nlb"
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
                  target_group_key = "develop_livekit_interview_7881"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "livekit_develop_alb_80" = {
      load_balancer_key = "livekit_develop_alb"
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
    "livekit_develop_alb_443" = {
      load_balancer_key = "livekit_develop_alb"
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
                  target_group_key = "livekit_ui_develop_tg"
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
    "livekit_develop_alb_443_1" = {
      listener_key = "livekit_develop_alb_443"
      priority     = 1
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "livekit_ui_develop_tg"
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
              values = ["develop-interviewui.talliant.ai"]
            },
          ]
        },
      ]
    }
    "livekit_develop_alb_443_2" = {
      listener_key = "livekit_develop_alb_443"
      priority     = 2
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "livekit_ui_develop_tg"
                  weight           = 9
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
          path_pattern = [
            {
              values = ["/login/*"]
            },
          ]
        },
      ]
    }
    "livekit_develop_alb_443_3" = {
      listener_key = "livekit_develop_alb_443"
      priority     = 3
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "develop_kokoro_tts_tg"
                  weight           = 100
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
              values = ["tts-dev.talliant.ai"]
            },
          ]
        },
      ]
    }
    "livekit_develop_alb_443_4" = {
      listener_key = "livekit_develop_alb_443"
      priority     = 4
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:ap-south-1:${local.aws_account_id}:targetgroup/Talliant-web-nextjs-tg/625f181c4dab3425"
                  weight = 4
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
              values = ["test.talliant.ai"]
            },
          ]
        },
      ]
    }
  }

  lb_target_group = {
    "develop_kokoro_tts_tg" = {
      name             = "develop-kokoro-tts-tg"
      port             = 8005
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
    "develop_livekit_interview_7880" = {
      name            = "develop-livekit-interview-7880"
      port            = 7880
      protocol        = "TCP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "7880"
          interval            = 30
          timeout             = 10
          healthy_threshold   = 5
          unhealthy_threshold = 2
        },
      ]
      deregistration_delay = 300
    }
    "develop_livekit_interview_7881" = {
      name            = "develop-livekit-interview-7881"
      port            = 7881
      protocol        = "TCP"
      vpc_id          = "vpc-0f5d6b1335ff6e372"
      target_type     = "ip"
      ip_address_type = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "TCP"
          port                = "7880"
          interval            = 30
          timeout             = 10
          healthy_threshold   = 5
          unhealthy_threshold = 2
        },
      ]
      deregistration_delay = 300
    }
    "develop_livekit_interview_udp" = {
      name            = "develop-livekit-interview-udp"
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
          interval            = 30
          timeout             = 10
          healthy_threshold   = 9
          unhealthy_threshold = 2
        },
      ]
      deregistration_delay = 300
    }
    "livekit_ui_develop_tg" = {
      name             = "livekit-ui-develop-tg"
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
          timeout             = 25
          healthy_threshold   = 10
          unhealthy_threshold = 10
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
  }
}

module "dev_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb                = local.lb
  lb_listener       = local.lb_listener
  lb_listener_rule  = local.lb_listener_rule
  lb_target_group   = local.lb_target_group
}

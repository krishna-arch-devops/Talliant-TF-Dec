locals {
  lb = {
    "talliant_qa_livekit_nlb" = {
      name                             = "talliant-qa-livekit-nlb"
      load_balancer_type               = "network"
      ip_address_type                  = "ipv4"
      security_groups                  = ["sg-03eed5f3527cef679", module.qa_security_groups.security_group_ids["talliant_qa_nlb_sg"]]
      internal                         = false
      subnets                          = ["subnet-02e925854c50fd618", "subnet-00c7499357434f3b0"]
      enable_deletion_protection       = false
      enable_cross_zone_load_balancing = false
    }
    "talliant_qa_ui_alb" = {
      name                       = "talliant-qa-ui-alb"
      load_balancer_type         = "application"
      ip_address_type            = "ipv4"
      security_groups            = [module.qa_security_groups.security_group_ids["talliant_qa_ui_alb_sg"]]
      internal                   = false
      subnets                    = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
      idle_timeout               = 60
      enable_deletion_protection = false
      drop_invalid_header_fields = false
      enable_http2               = true
    }
  }

  lb_listener = {
    "talliant_qa_livekit_nlb_7880" = {
      load_balancer_key = "talliant_qa_livekit_nlb"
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
                  target_group_key = "talliant_qa_nlb_7880_tcp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_qa_livekit_nlb_7881" = {
      load_balancer_key = "talliant_qa_livekit_nlb"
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
                  target_group_key = "talliant_qa_nlb_7881_tcp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_qa_livekit_nlb_443" = {
      load_balancer_key = "talliant_qa_livekit_nlb"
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
                  target_group_key = "talliant_qa_nlb_7880_tcp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_qa_livekit_nlb_50000" = {
      load_balancer_key = "talliant_qa_livekit_nlb"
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
                  target_group_key = "talliant_qa_nlb_50000_udp"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_qa_ui_alb_80" = {
      load_balancer_key = "talliant_qa_ui_alb"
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
    "talliant_qa_ui_alb_443" = {
      load_balancer_key = "talliant_qa_ui_alb"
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
                  target_group_key = "talliant_qa_interview_ui_tg"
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

  lb_target_group = {
    "talliant_qa_interview_ui_tg" = {
      name             = "talliant-qa-interview-ui-tg"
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
    "talliant_qa_livekit_server_80" = {
      name            = "talliant-qa-livekit-server-80"
      port            = 80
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
      deregistration_delay = 30
    }
    "talliant_qa_nlb_50000_udp" = {
      name            = "talliant-qa-nlb-50000-UDP"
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
    "talliant_qa_nlb_50001_udp" = {
      name            = "talliant-qa-nlb-50001-UDP"
      port            = 50001
      protocol        = "UDP"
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
    "talliant_qa_nlb_50004_udp" = {
      name            = "talliant-qa-nlb-50004-udp"
      port            = 50004
      protocol        = "UDP"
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
    "talliant_qa_nlb_50005_udp" = {
      name             = "talliant-qa-nlb-50005-UDP"
      port             = 50005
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
    "talliant_qa_nlb_7880_tcp" = {
      name            = "talliant-qa-nlb-7880-tcp"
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
    "talliant_qa_nlb_7881_tcp" = {
      name            = "talliant-qa-nlb-7881-tcp"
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
  }
}

module "qa_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb                = local.lb
  lb_listener       = local.lb_listener
  lb_target_group   = local.lb_target_group
}

locals {
  lb = {
    "talliantdevelop_shared_alb" = {
      name                       = "talliantdevelop-shared-alb"
      load_balancer_type         = "application"
      ip_address_type            = "ipv4"
      security_groups            = ["sg-044b5ece4909d7921"]
      internal                   = false
      subnets                    = ["subnet-0a499b00d51676134", "subnet-0b7b2edb98ed6b264"]
      idle_timeout               = 4000
      enable_deletion_protection = false
      drop_invalid_header_fields = false
      enable_http2               = true
    }
  }

  lb_listener = {
    "talliantdevelop_shared_alb_443" = {
      load_balancer_key = "talliantdevelop_shared_alb"
      port              = 443
      protocol          = "HTTPS"
      ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
      certificate_arn   = "arn:aws:acm:us-east-1:${local.aws_account_id}:certificate/115baab9-d233-4292-907d-a3ff97e7ed2c"
      default_action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "dev_hr_frontend"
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
    "talliantdevelop_shared_alb_80" = {
      load_balancer_key = "talliantdevelop_shared_alb"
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
  }

  lb_listener_rule = {
    "talliantdevelop_shared_alb_443_1" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 1
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "dev_profile_tg"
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
              values = ["dev-profile.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_2" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 2
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "email_tg_dev"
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
              values = ["dev-email.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_3" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 3
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "interview_tg_dev"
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
              values = ["dev-interview.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_4" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 4
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "screening_tg_dev"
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
              values = ["dev-screening.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_5" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 5
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "calling_tg_dev"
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
              values = ["dev-calling.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_6" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 6
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "exotel_tg_dev"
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
              values = ["dev-exotel.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_7" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 7
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "dev_whatsapp_tg"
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
              values = ["dev-whatsapp.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantdevelop_shared_alb_443_8" = {
      listener_key = "talliantdevelop_shared_alb_443"
      priority     = 8
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "candidate_tg_dev"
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
              values = ["candidate-dev.talliant.ai"]
            },
          ]
        },
      ]
    }
  }

  lb_target_group = {
    "calling_tg_dev" = {
      name             = "calling-tg-dev"
      port             = 8003
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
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
    "candidate_tg_dev" = {
      name             = "candidate-tg-dev"
      port             = 4173
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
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
    "dev_hr_frontend" = {
      name             = "dev-hr-frontend"
      port             = 8007
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/login"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
    "dev_profile_tg" = {
      name             = "dev-profile-tg"
      port             = 8001
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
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
    "email_tg_dev" = {
      name             = "email-tg-dev"
      port             = 8004
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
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
    "talliant_hr_dev" = {
      name             = "talliant-hr-dev"
      port             = 8007
      protocol         = "HTTP"
      vpc_id           = "vpc-070d1332bd3b91ba7"
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/login"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
      deregistration_delay = 300
    }
    "dev_whatsapp_tg" = {
      name                 = "dev-whatsapp-tg"
      port                 = 5000
      protocol             = "HTTP"
      vpc_id               = "vpc-070d1332bd3b91ba7"
      target_type          = "ip"
      protocol_version     = "HTTP1"
      ip_address_type      = "ipv4"
      deregistration_delay = "300"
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
    }
    "exotel_tg_dev" = {
      name                 = "exotel-tg-dev"
      port                 = 9000
      protocol             = "HTTP"
      vpc_id               = "vpc-070d1332bd3b91ba7"
      target_type          = "ip"
      protocol_version     = "HTTP1"
      ip_address_type      = "ipv4"
      deregistration_delay = "300"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/docs"
          interval            = 30
          timeout             = 5
          healthy_threshold   = 5
          unhealthy_threshold = 2
          matcher             = "200"
        },
      ]
    }
    "interview_tg_dev" = {
      name                 = "interview-tg-dev"
      port                 = 8005
      protocol             = "HTTP"
      vpc_id               = "vpc-070d1332bd3b91ba7"
      target_type          = "ip"
      protocol_version     = "HTTP1"
      ip_address_type      = "ipv4"
      deregistration_delay = "300"
      health_check = [
        {
          enabled             = true
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/"
          interval            = 30
          timeout             = 15
          healthy_threshold   = 10
          unhealthy_threshold = 6
          matcher             = "200"
        },
      ]
    }
    "screening_tg_dev" = {
      name                 = "screening-tg-dev"
      port                 = 8002
      protocol             = "HTTP"
      vpc_id               = "vpc-070d1332bd3b91ba7"
      target_type          = "ip"
      protocol_version     = "HTTP1"
      ip_address_type      = "ipv4"
      deregistration_delay = "300"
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

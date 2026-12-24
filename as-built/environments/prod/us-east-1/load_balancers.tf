locals {
  lb = {
    "talliantprod_shared_alb" = {
      name                       = "talliantprod-shared-alb"
      load_balancer_type         = "application"
      ip_address_type            = "ipv4"
      security_groups            = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
      internal                   = false
      subnets                    = [module.prod_networking.subnet_ids["talliantprod_public_0"], module.prod_networking.subnet_ids["talliantprod_public_1"]]
      idle_timeout               = 4000
      enable_deletion_protection = false
      drop_invalid_header_fields = false
      enable_http2               = true
    }
  }

  lb_listener = {
    "talliantprod_shared_alb_443" = {
      load_balancer_key = "talliantprod_shared_alb"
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
                  target_group_key = "talliant_hr_prod_tg"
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
    "talliantprod_shared_alb_80" = {
      load_balancer_key = "talliantprod_shared_alb"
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
    "talliantprod_shared_alb_443_1" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 1
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_profile_prod_tg"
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
              values = ["space-profile.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_2" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 2
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_email_prod_tg"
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
              values = ["space-email.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_3" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 3
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_interview_prod_tg"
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
              values = ["space-interview.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_4" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 4
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_screening_prod_tg"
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
              values = ["space-screening.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_5" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 5
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_calling_prod_tg"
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
              values = ["space-calling.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_6" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 6
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_exotel_prod_tg"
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
              values = ["space-exotel.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_7" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 7
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_whatsapp_prod_tg"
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
              values = ["space-whatsapp.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantprod_shared_alb_443_8" = {
      listener_key = "talliantprod_shared_alb_443"
      priority     = 8
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_candidate_prod_tg"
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
              values = ["candidate.talliant.ai"]
            },
          ]
        },
      ]
    }
  }

  lb_target_group = {
    "talliant_calling_prod_tg" = {
      name             = "talliant-calling-prod-tg"
      port             = 8003
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_candidate_prod_tg" = {
      name             = "talliant-candidate-prod-tg"
      port             = 4173
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_email_prod_tg" = {
      name             = "talliant-email-prod-tg"
      port             = 8004
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_exotel_prod_tg" = {
      name             = "talliant-exotel-prod-tg"
      port             = 9000
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
      target_type      = "ip"
      protocol_version = "HTTP1"
      ip_address_type  = "ipv4"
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
      deregistration_delay = 300
    }
    "talliant_hr_prod_tg" = {
      name             = "talliant-hr-prod-tg"
      port             = 8007
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_interview_prod_tg" = {
      name             = "talliant-interview-prod-tg"
      port             = 8005
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_profile_prod_tg" = {
      name             = "talliant-profile-prod-tg"
      port             = 8001
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_screening_prod_tg" = {
      name             = "talliant-screening-prod-tg"
      port             = 8002
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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
    "talliant_whatsapp_prod_tg" = {
      name             = "talliant-whatsapp-prod-tg"
      port             = 5000
      protocol         = "HTTP"
      vpc_id           = module.prod_networking.vpc_ids["talliantprod_vpc"]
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

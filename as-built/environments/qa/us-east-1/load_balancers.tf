locals {
  lb = {
    "talliantqa_shared_alb" = {
      name                       = "talliantqa-shared-alb"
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
    "talliantqa_shared_alb_80" = {
      load_balancer_key = "talliantqa_shared_alb"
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
    "talliantqa_shared_alb_443" = {
      load_balancer_key = "talliantqa_shared_alb"
      port              = 443
      protocol          = "HTTPS"
      ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
      certificate_arn   = "arn:aws:acm:us-east-1:${local.aws_account_id}:certificate/115baab9-d233-4292-907d-a3ff97e7ed2c"
      default_action = [
        {
          type = "forward"
          forward = [
            {
              target_group = [
                {
                  target_group_key = "talliant_hr_qa_tg1_child"
                  weight           = 1
                },
              ]
            },
          ]
        },
      ]
    }
  }

  lb_listener_rule = {
    "talliantqa_shared_alb_443_1" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 1
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-profile-tg/947847dda1ee0f95"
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
              values = ["profile.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_2" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 2
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-email-tg/db0496cbeba088eb"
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
              values = ["email.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_4" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 4
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-interview/4bc89a16ae4679bb"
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
              values = ["interview.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_5" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 5
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-screening-tg/0776c6b01c54d8a4"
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
              values = ["screening.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_6" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 6
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-calling-tg/f455ecd36cf512aa"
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
              values = ["calling.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_7" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 7
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-exotel-tg/7122dcd5343e5231"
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
              values = ["exotel-calling.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_8" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 8
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-whatsapp-tg/8b5614fa497a1705"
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
              values = ["whatsapp.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_9" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 9
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  arn    = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-candidate-tg/1b0371f0addb1721"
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
              values = ["candidate-qa.talliant.ai"]
            },
          ]
        },
      ]
    }
    "talliantqa_shared_alb_443_10" = {
      listener_key = "talliantqa_shared_alb_443"
      priority     = 10
      action = [
        {
          type  = "forward"
          order = 1
          forward = [
            {
              target_group = [
                {
                  target_group_key = "redis_dev_tg"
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
              values = ["redis-dev.talliant.ai"]
            },
          ]
        },
      ]
    }
  }

  lb_target_group = {
    "talliant_hr_qa_tg1_child" = {
      name             = "talliant-hr-QA-tg1-child"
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
    "redis_dev_tg" = {
      name                 = "redis-dev-tg"
      port                 = 6379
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

module "qa_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb                = local.lb
  lb_listener       = local.lb_listener
  lb_listener_rule  = local.lb_listener_rule
  lb_target_group   = local.lb_target_group
}

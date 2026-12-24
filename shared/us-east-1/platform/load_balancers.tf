locals {
  lb_target_group = {
    "talliant_calling_tg" = {
      name             = "talliant-calling-tg"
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
    "talliant_candidate_tg" = {
      name             = "talliant-candidate-tg"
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
    "talliant_email_tg" = {
      name             = "talliant-email-tg"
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
    "talliant_exotel_tg" = {
      name             = "talliant-exotel-tg"
      port             = 9000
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
    "talliant_interview" = {
      name             = "talliant-interview"
      port             = 8005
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
    "talliant_profile_tg" = {
      name             = "talliant-profile-tg"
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
    "talliant_screening_tg" = {
      name             = "talliant-screening-tg"
      port             = 8002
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
    "talliant_whatsapp_tg" = {
      name             = "talliant-whatsapp-tg"
      port             = 5000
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
  }
}

module "shared_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb_target_group   = local.lb_target_group
}

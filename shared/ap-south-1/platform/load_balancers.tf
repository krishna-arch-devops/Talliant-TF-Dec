locals {
  lb_target_group = {
    "talliant_web_nextjs_tg" = {
      name             = "Talliant-web-nextjs-tg"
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
    "talliantweb_api_port_tg" = {
      name             = "Talliantweb-api-port-tg"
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

module "shared_load_balancers" {
  source            = "../../../modules/load_balancers"
  adoption_approved = var.adoption_approved
  lb_target_group   = local.lb_target_group
}

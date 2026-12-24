locals {
  route53_zone = {
    "talliant_ai" = {
      name          = "talliant.ai."
      force_destroy = false
    }
  }
}

module "shared_dns" {
  source            = "../../../modules/dns"
  adoption_approved = var.adoption_approved
  route53_zone      = local.route53_zone
}

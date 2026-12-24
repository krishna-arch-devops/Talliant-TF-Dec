locals {
  acm_certificate = {
    "talliant_ai" = {
      domain_name               = "*.talliant.ai"
      subject_alternative_names = []
      validation_method         = "DNS"
      key_algorithm             = "RSA-2048"
    }
  }
}

module "shared_certificates" {
  source            = "../../../modules/certificates"
  adoption_approved = var.adoption_approved
  acm_certificate   = local.acm_certificate
}

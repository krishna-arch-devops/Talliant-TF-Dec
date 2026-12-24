locals {
  service_discovery_private_dns_namespace = {
    "qa_talliant_local" = {
      name = "qa.talliant.local"
      vpc  = "vpc-070d1332bd3b91ba7"
    }
  }
}

module "qa_integration" {
  source                                  = "../../../modules/integration"
  adoption_approved                       = var.adoption_approved
  service_discovery_private_dns_namespace = local.service_discovery_private_dns_namespace
}

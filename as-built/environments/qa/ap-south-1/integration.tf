locals {
  service_discovery_private_dns_namespace = {
    "talliant_qa" = {
      name        = "talliant-qa"
      description = "Service discovery for Talliant QA ECS services"
      vpc         = "vpc-0f5d6b1335ff6e372"
    }
  }
}

module "qa_integration" {
  source                                  = "../../../modules/integration"
  adoption_approved                       = var.adoption_approved
  service_discovery_private_dns_namespace = local.service_discovery_private_dns_namespace
}

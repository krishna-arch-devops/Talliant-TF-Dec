locals {
  service_discovery_private_dns_namespace = {
    "talliant_prod_local" = {
      name        = "talliant.prod.local"
      description = "Namespace for Prod"
      vpc         = module.prod_networking.vpc_ids["talliantprod_vpc"]
    }
  }
}

module "prod_integration" {
  source                                  = "../../../modules/integration"
  adoption_approved                       = var.adoption_approved
  service_discovery_private_dns_namespace = local.service_discovery_private_dns_namespace
}

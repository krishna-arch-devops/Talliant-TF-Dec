module "ecr" {
  source = "../../../modules/ecr"

  repositories      = local.repositories
  adoption_approved = var.adoption_approved
}

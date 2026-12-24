module "ecr" {
  source = "../../../modules/ecr"

  repositories        = local.repositories
  adoption_approved   = var.adoption_approved
  repository_policies = local.repository_policies
  lifecycle_policies  = local.lifecycle_policies
}

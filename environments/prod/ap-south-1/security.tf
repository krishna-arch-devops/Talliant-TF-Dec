locals {
  kms_alias = {
    "alias_talliantprodmongodb" = {
      name          = "alias/talliantprodmongodb"
      target_key_id = "d17ca01a-3ef3-4870-abf4-6ffa1b9d6dd3"
    }
  }
}

module "prod_security" {
  source            = "../../../modules/security"
  adoption_approved = var.adoption_approved
  kms_alias         = local.kms_alias
}

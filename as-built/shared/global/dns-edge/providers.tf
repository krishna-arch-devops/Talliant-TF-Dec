locals {
  aws_account_id = jsondecode(file("${path.module}/../../../account.json")).aws_account_id
}

provider "aws" {
  region              = "us-east-1"
  allowed_account_ids = [local.aws_account_id]
}

locals {
  s3_bucket = {
    "talliantprodalblogs" = {
      bucket        = "talliantprodalblogs"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "talliantprodalblogs" = {
      bucket_key = "talliantprodalblogs"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_policy = {
    "talliantprodalblogs" = {
      bucket_key = "talliantprodalblogs"
      policy     = file("${path.module}/policies/s3/talliantprodalblogs.json")
    }
  }

  s3_bucket_public_access_block = {
    "talliantprodalblogs" = {
      bucket_key              = "talliantprodalblogs"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "talliantprodalblogs" = {
      bucket_key = "talliantprodalblogs"
      rule = [
        {
          bucket_key_enabled = true
          apply_server_side_encryption_by_default = [
            {
              sse_algorithm = "AES256"
            },
          ]
        },
      ]
    }
  }
}

module "prod_storage" {
  source                                         = "../../../modules/storage"
  adoption_approved                              = var.adoption_approved
  s3_bucket                                      = local.s3_bucket
  s3_bucket_ownership_controls                   = local.s3_bucket_ownership_controls
  s3_bucket_policy                               = local.s3_bucket_policy
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
}

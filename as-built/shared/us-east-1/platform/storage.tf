locals {
  s3_bucket = {
    "hr_talliant_com" = {
      bucket        = "hr.talliant.com"
      force_destroy = false
    }
    "seceon_talliant" = {
      bucket        = "seceon-talliant"
      force_destroy = false
    }
    "talliant_prod1" = {
      bucket        = "talliant-prod1"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "hr_talliant_com" = {
      bucket_key = "hr_talliant_com"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
    "seceon_talliant" = {
      bucket_key = "seceon_talliant"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
    "talliant_prod1" = {
      bucket_key = "talliant_prod1"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_policy = {
    "hr_talliant_com" = {
      bucket_key = "hr_talliant_com"
      policy     = file("${path.module}/policies/s3/hr_talliant_com.json")
    }
    "seceon_talliant" = {
      bucket_key = "seceon_talliant"
      policy     = file("${path.module}/policies/s3/seceon_talliant.json")
    }
  }

  s3_bucket_public_access_block = {
    "hr_talliant_com" = {
      bucket_key              = "hr_talliant_com"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
    "seceon_talliant" = {
      bucket_key              = "seceon_talliant"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
    "talliant_prod1" = {
      bucket_key              = "talliant_prod1"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "hr_talliant_com" = {
      bucket_key = "hr_talliant_com"
      rule = [
        {
          bucket_key_enabled = false
          apply_server_side_encryption_by_default = [
            {
              sse_algorithm = "AES256"
            },
          ]
        },
      ]
    }
    "seceon_talliant" = {
      bucket_key = "seceon_talliant"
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
    "talliant_prod1" = {
      bucket_key = "talliant_prod1"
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

  s3_bucket_notification = {
    "talliant_prod1" = {
      bucket_key = "talliant_prod1"
      lambda_function = [
        {
          id                  = "2d02f2ef-b673-4279-8c37-366e19564c5e"
          lambda_function_arn = "arn:aws:lambda:us-east-1:${local.aws_account_id}:function:Talliant-process-resume-upload-by-hr-dev"
          events              = ["s3:ObjectCreated:*"]
        },
      ]
    }
  }
}

module "shared_storage" {
  source                                         = "../../../modules/storage"
  adoption_approved                              = var.adoption_approved
  s3_bucket                                      = local.s3_bucket
  s3_bucket_ownership_controls                   = local.s3_bucket_ownership_controls
  s3_bucket_policy                               = local.s3_bucket_policy
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
  s3_bucket_notification                         = local.s3_bucket_notification
}

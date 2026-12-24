locals {
  s3_bucket = {
    "talliant_dev" = {
      bucket        = "talliant-dev"
      force_destroy = false
    }
    "talliant_proctoring_dev_artifacts" = {
      bucket        = "talliant-proctoring-dev-artifacts"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "talliant_dev" = {
      bucket_key = "talliant_dev"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
    "talliant_proctoring_dev_artifacts" = {
      bucket_key = "talliant_proctoring_dev_artifacts"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_policy = {
    "talliant_dev" = {
      bucket_key = "talliant_dev"
      policy     = file("${path.module}/policies/s3/talliant_dev.json")
    }
  }

  s3_bucket_public_access_block = {
    "talliant_dev" = {
      bucket_key              = "talliant_dev"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
    "talliant_proctoring_dev_artifacts" = {
      bucket_key              = "talliant_proctoring_dev_artifacts"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "talliant_dev" = {
      bucket_key = "talliant_dev"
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
    "talliant_proctoring_dev_artifacts" = {
      bucket_key = "talliant_proctoring_dev_artifacts"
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
    "talliant_dev" = {
      bucket_key = "talliant_dev"
      lambda_function = [
        {
          id                  = "866ea8d0-3d87-4420-9dff-743316425324"
          lambda_function_arn = "arn:aws:lambda:us-east-1:${local.aws_account_id}:function:Talliant-process-resume-upload-by-hr-prod"
          events              = ["s3:ObjectCreated:*"]
          filter_prefix       = "initial_resume_upload/"
        },
        {
          id                  = "0472e700-ffcc-4197-af0d-22be07a2c9bf"
          lambda_function_arn = "arn:aws:lambda:us-east-1:${local.aws_account_id}:function:trigger-Proctoring-dev"
          events              = ["s3:ObjectCreated:*"]
          filter_prefix       = "interview_recordings/"
        },
      ]
    }
  }

  s3_bucket_cors_configuration = {
    "talliant_dev" = {
      bucket_key = "talliant_dev"
      cors_rule = [
        {
          allowed_headers = ["*"]
          allowed_methods = ["GET"]
          allowed_origins = ["*"]
          expose_headers  = ["Content-Length", "Content-Type", "ETag"]
        },
      ]
    }
  }
}

module "dev_storage" {
  source                                         = "../../../modules/storage"
  adoption_approved                              = var.adoption_approved
  s3_bucket                                      = local.s3_bucket
  s3_bucket_ownership_controls                   = local.s3_bucket_ownership_controls
  s3_bucket_policy                               = local.s3_bucket_policy
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
  s3_bucket_notification                         = local.s3_bucket_notification
  s3_bucket_cors_configuration                   = local.s3_bucket_cors_configuration
}

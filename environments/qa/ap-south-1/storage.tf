locals {
  s3_bucket = {
    "talliant_qa_codepipeline_artifacts" = {
      bucket        = "talliant-qa-codepipeline-artifacts"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "talliant_qa_codepipeline_artifacts" = {
      bucket_key = "talliant_qa_codepipeline_artifacts"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_public_access_block = {
    "talliant_qa_codepipeline_artifacts" = {
      bucket_key              = "talliant_qa_codepipeline_artifacts"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "talliant_qa_codepipeline_artifacts" = {
      bucket_key = "talliant_qa_codepipeline_artifacts"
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

module "qa_storage" {
  source                                         = "../../../modules/storage"
  adoption_approved                              = var.adoption_approved
  s3_bucket                                      = local.s3_bucket
  s3_bucket_ownership_controls                   = local.s3_bucket_ownership_controls
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
}

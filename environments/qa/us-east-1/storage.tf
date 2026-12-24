locals {
  s3_bucket = {
    "talliant_automation_qa" = {
      bucket        = "talliant-automation-qa"
      force_destroy = false
    }
    "talliant_qa" = {
      bucket        = "talliant-qa"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "talliant_automation_qa" = {
      bucket_key = "talliant_automation_qa"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
    "talliant_qa" = {
      bucket_key = "talliant_qa"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_policy = {
    "talliant_automation_qa" = {
      bucket_key = "talliant_automation_qa"
      policy     = file("${path.module}/policies/s3/talliant_automation_qa.json")
    }
    "talliant_qa" = {
      bucket_key = "talliant_qa"
      policy     = file("${path.module}/policies/s3/talliant_qa.json")
    }
  }

  s3_bucket_public_access_block = {
    "talliant_automation_qa" = {
      bucket_key              = "talliant_automation_qa"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
    "talliant_qa" = {
      bucket_key              = "talliant_qa"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "talliant_automation_qa" = {
      bucket_key = "talliant_automation_qa"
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
    "talliant_qa" = {
      bucket_key = "talliant_qa"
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
    "talliant_qa" = {
      bucket_key = "talliant_qa"
      lambda_function = [
        {
          id                  = "14db14b4-55c3-4503-8d73-55e6fe550c64"
          lambda_function_arn = module.qa_automation.function_arns["talliant_process_resume_upload_by_hr_qa"]
          events              = ["s3:ObjectCreated:*"]
          filter_prefix       = "initial_resume_upload/"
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
  s3_bucket_policy                               = local.s3_bucket_policy
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
  s3_bucket_notification                         = local.s3_bucket_notification
}

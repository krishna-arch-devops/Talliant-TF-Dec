locals {
  efs_access_point = {
    "models_accesspoint" = {
      file_system_key = "talliant_model_efs"
      tags            = { "Name" = "models-accesspoint", "env" = "qa-dev-prod" }
      posix_user = [
        {
          gid = 1000
          uid = 1000
        },
      ]
      root_directory = [
        {
          path = "/models"
          creation_info = [
            {
              owner_gid   = 1000
              owner_uid   = 1000
              permissions = "755"
            },
          ]
        },
      ]
    }
    "root_accesspoint" = {
      file_system_key = "talliant_model_efs"
      tags            = { "Name" = "root-accesspoint" }
      posix_user = [
        {
          gid = 1000
          uid = 1000
        },
      ]
      root_directory = [
        {
          path = "/"
        },
      ]
    }
    "supertonic_models_accesspoint" = {
      file_system_key = "talliant_model_efs"
      tags            = { "Name" = "supertonic-models-accesspoint" }
      posix_user = [
        {
          gid = 1000
          uid = 1000
        },
      ]
      root_directory = [
        {
          path = "/supertonic_models"
          creation_info = [
            {
              owner_gid   = 1000
              owner_uid   = 1000
              permissions = "755"
            },
          ]
        },
      ]
    }
    "egress" = {
      file_system_key = "egress"
      tags            = { "Name" = "Egress-EFS-access" }
      posix_user = [
        {
          uid = 1000
          gid = 1000
        },
      ]
      root_directory = [
        {
          path = "/home/egress/tmp"
          creation_info = [
            {
              owner_uid   = 1000
              owner_gid   = 1000
              permissions = "755"
            },
          ]
        },
      ]
    }
  }

  efs_file_system = {
    "talliant_model_efs" = {
      creation_token   = "console-fca0eb36-0c4e-4caf-90d3-2fa6a21566db"
      encrypted        = true
      kms_key_id       = "arn:aws:kms:ap-south-1:${local.aws_account_id}:key/213b96a9-a60e-4354-b633-72c2c01a0c07"
      performance_mode = "generalPurpose"
      throughput_mode  = "elastic"
      tags             = { "Name" = "talliant-model-efs", "env" = "qa-dev-prod" }
      lifecycle_policy = [
        {
          transition_to_ia = "AFTER_30_DAYS"
        },
        {
          transition_to_archive = "AFTER_90_DAYS"
        },
      ]
    }
    "egress" = {
      creation_token   = "console-05d5ee29-8fe5-4b78-82a7-87d935149d12"
      encrypted        = true
      kms_key_id       = "arn:aws:kms:ap-south-1:${local.aws_account_id}:key/213b96a9-a60e-4354-b633-72c2c01a0c07"
      performance_mode = "generalPurpose"
      throughput_mode  = "elastic"
      tags             = { "Name" = "Egress-EFS" }
      lifecycle_policy = [
        {
          transition_to_ia = "AFTER_30_DAYS"
        },
        {
          transition_to_archive = "AFTER_90_DAYS"
        },
      ]
    }
  }

  efs_mount_target = {
    "talliant_model_efs_subnet_09d2df39696e55937" = {
      file_system_key = "talliant_model_efs"
      subnet_id       = "subnet-09d2df39696e55937"
      ip_address      = "10.0.4.228"
      security_groups = ["sg-0adcaeba2f84690ef"]
    }
    "talliant_model_efs_subnet_018980cfb3d13b5b4" = {
      file_system_key = "talliant_model_efs"
      subnet_id       = "subnet-018980cfb3d13b5b4"
      ip_address      = "10.0.3.133"
      security_groups = ["sg-0adcaeba2f84690ef"]
    }
    "egress_ap-south-1b" = {
      file_system_key = "egress"
      subnet_id       = "subnet-09d2df39696e55937"
      ip_address      = "10.0.4.254"
      security_groups = ["sg-03eed5f3527cef679"]
    }
    "egress_ap-south-1a" = {
      file_system_key = "egress"
      subnet_id       = "subnet-018980cfb3d13b5b4"
      ip_address      = "10.0.3.21"
      security_groups = ["sg-03eed5f3527cef679"]
    }
  }

  s3_bucket = {
    "talliantwebsiteimages" = {
      bucket        = "talliantwebsiteimages"
      force_destroy = false
    }
  }

  s3_bucket_ownership_controls = {
    "talliantwebsiteimages" = {
      bucket_key = "talliantwebsiteimages"
      rule = [
        {
          object_ownership = "BucketOwnerEnforced"
        },
      ]
    }
  }

  s3_bucket_policy = {
    "talliantwebsiteimages" = {
      bucket_key = "talliantwebsiteimages"
      policy     = file("${path.module}/policies/s3/talliantwebsiteimages.json")
    }
  }

  s3_bucket_public_access_block = {
    "talliantwebsiteimages" = {
      bucket_key              = "talliantwebsiteimages"
      block_public_acls       = true
      ignore_public_acls      = true
      block_public_policy     = true
      restrict_public_buckets = true
    }
  }

  s3_bucket_server_side_encryption_configuration = {
    "talliantwebsiteimages" = {
      bucket_key = "talliantwebsiteimages"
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

  efs_backup_policy = {
    "egress" = {
      file_system_key = "egress"
      backup_policy = [
        {
          status = "ENABLED"
        },
      ]
    }
    "models" = {
      file_system_key = "talliant_model_efs"
      backup_policy = [
        {
          status = "ENABLED"
        },
      ]
    }
  }
}

module "shared_storage" {
  source                                         = "../../../modules/storage"
  adoption_approved                              = var.adoption_approved
  efs_access_point                               = local.efs_access_point
  efs_file_system                                = local.efs_file_system
  efs_mount_target                               = local.efs_mount_target
  s3_bucket                                      = local.s3_bucket
  s3_bucket_ownership_controls                   = local.s3_bucket_ownership_controls
  s3_bucket_policy                               = local.s3_bucket_policy
  s3_bucket_public_access_block                  = local.s3_bucket_public_access_block
  s3_bucket_server_side_encryption_configuration = local.s3_bucket_server_side_encryption_configuration
  efs_backup_policy                              = local.efs_backup_policy
}

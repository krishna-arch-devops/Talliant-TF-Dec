variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "s3_bucket" {
  type = map(object({
    bucket        = optional(string)
    force_destroy = optional(bool)
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_ownership_controls" {
  type = map(object({
    bucket_key = string
    rule = list(object({
      object_ownership = string
    }))
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_policy" {
  type = map(object({
    bucket_key = string
    policy     = string
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_public_access_block" {
  type = map(object({
    bucket_key              = string
    block_public_acls       = optional(bool)
    ignore_public_acls      = optional(bool)
    block_public_policy     = optional(bool)
    restrict_public_buckets = optional(bool)
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_server_side_encryption_configuration" {
  type = map(object({
    bucket_key = string
    rule = list(object({
      bucket_key_enabled = optional(bool)
      apply_server_side_encryption_by_default = optional(list(object({
        sse_algorithm = string
      })), [])
    }))
  }))
  default  = {}
  nullable = false
}

variable "efs_access_point" {
  type = map(object({
    file_system_key = string
    tags            = optional(map(string))
    posix_user = optional(list(object({
      gid = number
      uid = number
    })), [])
    root_directory = optional(list(object({
      path = optional(string)
      creation_info = optional(list(object({
        owner_gid   = number
        owner_uid   = number
        permissions = string
      })), [])
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "efs_file_system" {
  type = map(object({
    creation_token   = optional(string)
    encrypted        = optional(bool)
    kms_key_id       = optional(string)
    performance_mode = optional(string)
    throughput_mode  = optional(string)
    tags             = optional(map(string))
    lifecycle_policy = optional(list(object({
      transition_to_ia      = optional(string)
      transition_to_archive = optional(string)
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "efs_mount_target" {
  type = map(object({
    file_system_key = string
    subnet_id       = string
    ip_address      = optional(string)
    security_groups = optional(set(string))
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_notification" {
  description = "One notification configuration per bucket_key, including every captured Lambda route."
  type = map(object({
    bucket_key = string
    lambda_function = optional(list(object({
      id                  = optional(string)
      lambda_function_arn = optional(string)
      events              = set(string)
      filter_prefix       = optional(string)
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "s3_bucket_cors_configuration" {
  type = map(object({
    bucket_key = string
    cors_rule = list(object({
      allowed_headers = optional(set(string))
      allowed_methods = set(string)
      allowed_origins = set(string)
      expose_headers  = optional(set(string))
    }))
  }))
  default  = {}
  nullable = false
}

variable "efs_backup_policy" {
  type = map(object({
    file_system_key = string
    backup_policy = list(object({
      status = string
    }))
  }))
  default  = {}
  nullable = false
}

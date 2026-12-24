resource "aws_codebuild_project" "this" {
  for_each = toset(nonsensitive(keys(var.codebuild_project)))

  name           = var.codebuild_project[each.key].name
  service_role   = var.codebuild_project[each.key].service_role
  source_version = var.codebuild_project[each.key].source_version
  encryption_key = var.codebuild_project[each.key].encryption_key
  build_timeout  = var.codebuild_project[each.key].build_timeout
  queued_timeout = var.codebuild_project[each.key].queued_timeout
  tags           = var.codebuild_project[each.key].tags
  dynamic "source" {
    for_each = var.codebuild_project[each.key].source
    content {
      type      = source.value.type
      location  = source.value.location
      buildspec = source.value.buildspec
    }
  }
  dynamic "artifacts" {
    for_each = var.codebuild_project[each.key].artifacts
    content {
      type     = artifacts.value.type
      location = artifacts.value.location
    }
  }
  dynamic "environment" {
    for_each = var.codebuild_project[each.key].environment
    content {
      type                        = environment.value.type
      compute_type                = environment.value.compute_type
      image                       = environment.value.image
      privileged_mode             = environment.value.privileged_mode
      image_pull_credentials_type = environment.value.image_pull_credentials_type
      dynamic "environment_variable" {
        for_each = environment.value.environment_variable
        content {
          name  = environment_variable.value.name
          type  = environment_variable.value.type
          value = environment_variable.value.value
        }
      }
    }
  }
  dynamic "cache" {
    for_each = var.codebuild_project[each.key].cache
    content {
      type = cache.value.type
    }
  }
  dynamic "logs_config" {
    for_each = var.codebuild_project[each.key].logs_config
    content {
      dynamic "cloudwatch_logs" {
        for_each = logs_config.value.cloudwatch_logs
        content {
          status = cloudwatch_logs.value.status
        }
      }
      dynamic "s3_logs" {
        for_each = logs_config.value.s3_logs
        content {
          status              = s3_logs.value.status
          encryption_disabled = s3_logs.value.encryption_disabled
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

locals {
  codebuild_project = {
    "talliant_automation_prod" = {
      name           = "talliant-automation-prod"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-automation.git"
          buildspec = var.codebuild_buildspec["talliant-automation-prod"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-prod"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-prod"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-prod"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-prod"]["ACCOUNT_ID"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_prod_proctoring_build" = {
      name           = "talliant-prod-proctoring-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-prod-proctoring-build-service-role"
      source_version = "prod"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliant-proctoring"
          buildspec = var.codebuild_buildspec["talliant-prod-proctoring-build"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_SMALL"
          image                       = local.platform_versions.codebuild.amazon_linux_x86
          privileged_mode             = true
          image_pull_credentials_type = "CODEBUILD"
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_calling" = {
      name           = "talliant-calling"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-calling"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-calling"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-calling"]["DOCKERHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_candidate" = {
      name           = "talliant-candidate"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "candidate-prod"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-candidate"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate"]["ACCOUNT_ID"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_crons" = {
      name           = "talliant-crons"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-crons"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-crons"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-crons"]["DOCKERHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_email" = {
      name           = "talliant-email"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-email"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-email"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-email"]["DOCKERHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_exotel" = {
      name           = "talliant-exotel"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantindia"
          buildspec = var.codebuild_buildspec["talliant-exotel"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel"]["ACCOUNT_ID"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_frontend" = {
      name           = "talliant-frontend"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "candidate-prod"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-frontend"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend"]["ACCOUNT_ID"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_interview" = {
      name           = "talliant-interview"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-interview"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-interview"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-interview"]["DOCKERHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_job_profile" = {
      name           = "talliant-job-profile"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "space-prod"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-jobprofile.git"
          buildspec = var.codebuild_buildspec["talliant-job-profile"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "GITHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile"]["GITHUB_USERNAME"]
            },
            {
              name  = "GITHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile"]["GITHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_screening" = {
      name           = "talliant-screening"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-screening"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-screening"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-screening"]["DOCKERHUB_TOKEN"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
    "talliant_whatsapp_bot" = {
      name           = "talliant-whatsapp-bot"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/whatsappbot"
          buildspec = var.codebuild_buildspec["talliant-whatsapp-bot"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_MEDIUM"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot"]["ACCOUNT_ID"]
            },
          ]
        },
      ]
      cache = [
        {
          type = "NO_CACHE"
        },
      ]
      logs_config = [
        {
          cloudwatch_logs = [
            {
              status = "ENABLED"
            },
          ]
          s3_logs = [
            {
              status              = "DISABLED"
              encryption_disabled = false
            },
          ]
        },
      ]
    }
  }

  codepipeline = {
    "talliant_prod_proctoring_pipeline" = {
      name           = "talliant-prod-proctoring-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-talliant-prod-proctoring"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-prod-proctoring-pipeline/Source/Source"], { "BranchName" = "prod", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/da649bbe-6c0f-4a20-9d7d-70434559b6d2" })
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-prod-proctoring-build" }
            },
          ]
        },
        {
          name = "Approval-Gate"
          action = [
            {
              name             = "Manual-Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["talliant-prod-proctoring-pipeline/Approval-Gate/Manual-Approval"]
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-PROD-proctoring-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "calling" = {
      name           = "calling"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["calling/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["calling/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-calling" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-calling-task-prod-service" }
            },
          ]
        },
      ]
    }
    "candidate" = {
      name           = "candidate"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["candidate/Source/Source"], { "BranchName" = "candidate-prod", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/af4e6f28-da55-4065-90fb-14c9d37e26d5" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["candidate/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-candidate" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-candidate-portal-task-prod-service" }
            },
          ]
        },
      ]
    }
    "crons" = {
      name           = "crons"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["crons/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval-Prod"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["crons/Approval-Prod/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-crons" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-crons-task-prod-service" }
            },
          ]
        },
      ]
    }
    "email" = {
      name           = "email"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["email/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["email/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-email" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-email-task-prod-service-3xfccczb" }
            },
          ]
        },
      ]
    }
    "exotel" = {
      name           = "exotel"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["exotel/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["exotel/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-exotel" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "exotel-calling-task-prod-service" }
            },
          ]
        },
      ]
    }
    "frontend" = {
      name           = "frontend"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["frontend/Source/Source"], { "BranchName" = "candidate-prod", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/af4e6f28-da55-4065-90fb-14c9d37e26d5" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["frontend/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-frontend" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-frontend-prod-service" }
            },
          ]
        },
      ]
    }
    "interview" = {
      name           = "interview"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["interview/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["interview/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-interview" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-interview-task-prod" }
            },
          ]
        },
      ]
    }
    "profile" = {
      name           = "profile"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["profile/Source/Source"], { "BranchName" = "space-prod-test", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["profile/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-job-profile" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-profile-task-prod-service" }
            },
          ]
        },
      ]
    }
    "screening" = {
      name           = "screening"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["screening/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["screening/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-screening" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-screening-task-prod-service-ahwhdorm" }
            },
          ]
        },
      ]
    }
    "whatsapp" = {
      name           = "whatsapp"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-profile-qa"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-us-east-1-5abb28807733-49dc-869a-d98c2d3852ae"
        },
      ]
      stage = [
        {
          name = "Source"
          action = [
            {
              name             = "Source"
              category         = "Source"
              owner            = "AWS"
              provider         = "CodeStarSourceConnection"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["whatsapp/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/7f8cf5b5-1637-4692-b423-ce927399f8aa" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Approval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["whatsapp/Approval/Approval"]
            },
          ]
        },
        {
          name = "Build"
          action = [
            {
              name             = "Build"
              category         = "Build"
              owner            = "AWS"
              provider         = "CodeBuild"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-whatsapp-bot" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "Deploy"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantprod-ecs-cluster", "ServiceName" = "talliant-whatsapp-bot-task-prod-service" }
            },
          ]
        },
      ]
    }
  }
}

module "prod_cicd" {
  source            = "../../../modules/cicd"
  adoption_approved = var.adoption_approved
  codebuild_project = local.codebuild_project
  codepipeline      = local.codepipeline
}

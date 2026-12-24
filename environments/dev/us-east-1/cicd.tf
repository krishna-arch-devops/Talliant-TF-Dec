locals {
  codebuild_project = {
    "talliant_calling_dev" = {
      name           = "talliant-calling-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-calling-dev"]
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
              value = var.codebuild_environment_values["talliant-calling-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-calling-dev"]["DOCKERHUB_TOKEN"]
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
    "talliant_candidate_dev" = {
      name           = "talliant-candidate-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "candidate-dev"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-candidate-dev"]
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
              value = var.codebuild_environment_values["talliant-candidate-dev"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-dev"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-dev"]["ACCOUNT_ID"]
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
    "talliant_crons_dev" = {
      name           = "talliant-crons-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-crons-dev"]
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
              value = var.codebuild_environment_values["talliant-crons-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-crons-dev"]["DOCKERHUB_TOKEN"]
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
    "talliant_dev_proctoring_build" = {
      name           = "talliant-dev-proctoring-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-dev-proctoring-build-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliant-proctoring"
          buildspec = var.codebuild_buildspec["talliant-dev-proctoring-build"]
        },
      ]
      artifacts = [
        {
          type     = "S3"
          location = "talliant-proctoring-dev-artifacts"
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
    "talliant_email_dev" = {
      name           = "talliant-email-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-email-dev"]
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
              value = var.codebuild_environment_values["talliant-email-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-email-dev"]["DOCKERHUB_TOKEN"]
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
    "talliant_exotel_dev" = {
      name           = "talliant-exotel-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantindia"
          buildspec = var.codebuild_buildspec["talliant-exotel-dev"]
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
              value = var.codebuild_environment_values["talliant-exotel-dev"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-dev"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-dev"]["ACCOUNT_ID"]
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
    "talliant_frontend_dev" = {
      name           = "talliant-frontend-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "dev"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-frontend-dev"]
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
              value = var.codebuild_environment_values["talliant-frontend-dev"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-dev"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-dev"]["ACCOUNT_ID"]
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
    "talliant_interview_dev" = {
      name           = "talliant-interview-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-interview-dev"]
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
              value = var.codebuild_environment_values["talliant-interview-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-interview-dev"]["DOCKERHUB_TOKEN"]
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
    "talliant_job_profile_dev" = {
      name           = "talliant-job-profile-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-jobprofile.git"
          buildspec = var.codebuild_buildspec["talliant-job-profile-dev"]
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
              value = var.codebuild_environment_values["talliant-job-profile-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-dev"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "GITHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-dev"]["GITHUB_USERNAME"]
            },
            {
              name  = "GITHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-dev"]["GITHUB_TOKEN"]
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
    "talliant_screening_dev" = {
      name           = "talliant-screening-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-screening-dev"]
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
              value = var.codebuild_environment_values["talliant-screening-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-screening-dev"]["DOCKERHUB_TOKEN"]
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
    "talliant_whatsapp_bot_dev" = {
      name           = "talliant-whatsapp-bot-dev"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/whatsappbot"
          buildspec = var.codebuild_buildspec["talliant-whatsapp-bot-dev"]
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
              value = var.codebuild_environment_values["talliant-whatsapp-bot-dev"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-dev"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-dev"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-dev"]["ACCOUNT_ID"]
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
    "calling_dev" = {
      name           = "calling-dev"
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
              configuration    = merge(var.pipeline_action_configuration["calling-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-calling-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-calling-service" }
            },
          ]
        },
      ]
    }
    "candidate_dev" = {
      name           = "candidate-dev"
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
              configuration    = merge(var.pipeline_action_configuration["candidate-dev/Source/Source"], { "BranchName" = "candidate-dev", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/af4e6f28-da55-4065-90fb-14c9d37e26d5" })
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
              configuration    = { "ProjectName" = "talliant-candidate-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-candidate-portal-task-dev-service" }
            },
          ]
        },
      ]
    }
    "crons_dev" = {
      name           = "crons-dev"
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
              configuration    = merge(var.pipeline_action_configuration["crons-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-crons-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-crons-task-service" }
            },
          ]
        },
      ]
    }
    "email_dev" = {
      name           = "email-dev"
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
              configuration    = merge(var.pipeline_action_configuration["email-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-email-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-email-service" }
            },
          ]
        },
      ]
    }
    "exotel_dev" = {
      name           = "exotel-dev"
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
              configuration    = merge(var.pipeline_action_configuration["exotel-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-exotel-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "exotel-calling-task-dev-service" }
            },
          ]
        },
      ]
    }
    "frontend_dev" = {
      name           = "frontend-dev"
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
              configuration    = merge(var.pipeline_action_configuration["frontend-dev/Source/Source"], { "BranchName" = "dev", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-frontend-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-hr-dev-task" }
            },
          ]
        },
      ]
    }
    "interview_dev" = {
      name           = "interview-dev"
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
              configuration    = merge(var.pipeline_action_configuration["interview-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-interview-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-interview-service" }
            },
          ]
        },
      ]
    }
    "profile_dev" = {
      name           = "profile-dev"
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
              configuration    = merge(var.pipeline_action_configuration["profile-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-job-profile-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-profile-service-develop" }
            },
          ]
        },
      ]
    }
    "screening_dev" = {
      name           = "screening-dev"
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
              configuration    = merge(var.pipeline_action_configuration["screening-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-screening-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-screening-service" }
            },
          ]
        },
      ]
    }
    "talliant_dev_proctoring_pipeline" = {
      name           = "talliant-dev-proctoring-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-talliant-dev-proctoring"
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
              configuration    = merge(var.pipeline_action_configuration["talliant-dev-proctoring-pipeline/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/da649bbe-6c0f-4a20-9d7d-70434559b6d2" })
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
              configuration    = { "ProjectName" = "talliant-dev-proctoring-build" }
            },
          ]
        },
        {
          name = "Deploy"
          action = [
            {
              name             = "DeployToECS"
              category         = "Deploy"
              owner            = "AWS"
              provider         = "ECS"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-dev-proctoring-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "whatsapp_dev" = {
      name           = "whatsapp-dev"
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
              configuration    = merge(var.pipeline_action_configuration["whatsapp-dev/Source/Source"], { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = { "ProjectName" = "talliant-whatsapp-bot-dev" }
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
              configuration    = { "ClusterName" = "talliantdev-ecs-cluster", "ServiceName" = "talliant-whatsapp-bot-task-dev-service" }
            },
          ]
        },
      ]
    }
  }
}

module "dev_cicd" {
  source            = "../../../modules/cicd"
  adoption_approved = var.adoption_approved
  codebuild_project = local.codebuild_project
  codepipeline      = local.codepipeline
}

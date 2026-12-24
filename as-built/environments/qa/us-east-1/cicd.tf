locals {
  codebuild_project = {
    "talliant_automation_qa" = {
      name           = "talliant-automation-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-automation-qa-service-role-new"
      source_version = "qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-automation.git"
          buildspec = var.codebuild_buildspec["talliant-automation-qa"]
        },
      ]
      artifacts = [
        {
          type     = "S3"
          location = "talliant-automation-qa"
        },
      ]
      environment = [
        {
          type                        = "LINUX_CONTAINER"
          compute_type                = "BUILD_GENERAL1_SMALL"
          image                       = local.platform_versions.codebuild.amazon_linux_x86_legacy
          privileged_mode             = false
          image_pull_credentials_type = "CODEBUILD"
          environment_variable = [
            {
              name  = "AWS_DEFAULT_REGION"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-qa"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-automation-qa"]["ACCOUNT_ID"]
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
    "talliant_calling_qa" = {
      name           = "talliant-calling-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-calling-qa"]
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
              value = var.codebuild_environment_values["talliant-calling-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-calling-qa"]["DOCKERHUB_TOKEN"]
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
    "talliant_candidate_qa" = {
      name           = "talliant-candidate-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "candidate-qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-candidate-qa"]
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
              value = var.codebuild_environment_values["talliant-candidate-qa"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-candidate-qa"]["ACCOUNT_ID"]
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
    "talliant_crons_qa" = {
      name           = "talliant-crons-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-crons-qa"]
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
              value = var.codebuild_environment_values["talliant-crons-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-crons-qa"]["DOCKERHUB_TOKEN"]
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
    "talliant_email_qa" = {
      name           = "talliant-email-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-email-qa"]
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
              value = var.codebuild_environment_values["talliant-email-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-email-qa"]["DOCKERHUB_TOKEN"]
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
    "talliant_exotel_qa" = {
      name           = "talliant-exotel-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantindia"
          buildspec = var.codebuild_buildspec["talliant-exotel-qa"]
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
              value = var.codebuild_environment_values["talliant-exotel-qa"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-exotel-qa"]["ACCOUNT_ID"]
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
    "talliant_frontend_qa" = {
      name           = "talliant-frontend-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-dashboard"
          buildspec = var.codebuild_buildspec["talliant-frontend-qa"]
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
              value = var.codebuild_environment_values["talliant-frontend-qa"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-frontend-qa"]["ACCOUNT_ID"]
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
    "talliant_interview_qa" = {
      name           = "talliant-interview-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-interview-qa"]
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
              value = var.codebuild_environment_values["talliant-interview-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-interview-qa"]["DOCKERHUB_TOKEN"]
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
    "talliant_job_profile_qa" = {
      name           = "talliant-job-profile-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-jobprofile.git"
          buildspec = var.codebuild_buildspec["talliant-job-profile-qa"]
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
              value = var.codebuild_environment_values["talliant-job-profile-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "GITHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-qa"]["GITHUB_USERNAME"]
            },
            {
              name  = "GITHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-qa"]["GITHUB_TOKEN"]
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
    "talliant_job_profile_test" = {
      name           = "talliant-job-profile-test"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-job-profile-service-role"
      source_version = "space-prod-test"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-jobprofile.git"
          buildspec = var.codebuild_buildspec["talliant-job-profile-test"]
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
              value = var.codebuild_environment_values["talliant-job-profile-test"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-test"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "GITHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-test"]["GITHUB_USERNAME"]
            },
            {
              name  = "GITHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-job-profile-test"]["GITHUB_TOKEN"]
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
    "talliant_qa_proctoring_build" = {
      name           = "talliant-qa-proctoring-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-qa-proctoring-build-service-role"
      source_version = "qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliant-proctoring"
          buildspec = var.codebuild_buildspec["talliant-qa-proctoring-build"]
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
    "talliant_screening_qa" = {
      name           = "talliant-screening-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening.git"
          buildspec = var.codebuild_buildspec["talliant-screening-qa"]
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
              value = var.codebuild_environment_values["talliant-screening-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-screening-qa"]["DOCKERHUB_TOKEN"]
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
    "talliant_whatsapp_bot_qa" = {
      name           = "talliant-whatsapp-bot-qa"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-admin-dev-service-role"
      source_version = "qa"
      encryption_key = "arn:aws:kms:us-east-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/whatsappbot"
          buildspec = var.codebuild_buildspec["talliant-whatsapp-bot-qa"]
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
              value = var.codebuild_environment_values["talliant-whatsapp-bot-qa"]["AWS_DEFAULT_REGION"]
            },
            {
              name  = "DOCKERHUB_USERNAME"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-qa"]["DOCKERHUB_USERNAME"]
            },
            {
              name  = "DOCKERHUB_TOKEN"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-qa"]["DOCKERHUB_TOKEN"]
            },
            {
              name  = "ACCOUNT_ID"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-whatsapp-bot-qa"]["ACCOUNT_ID"]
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
    "calling_qa" = {
      name           = "calling-qa"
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
              configuration    = merge(var.pipeline_action_configuration["calling-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["calling-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-calling-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-calling-service" }
            },
          ]
        },
      ]
    }
    "candidate_qa" = {
      name           = "candidate-qa"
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
              configuration    = merge(var.pipeline_action_configuration["candidate-qa/Source/Source"], { "BranchName" = "candidate-qa", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/af4e6f28-da55-4065-90fb-14c9d37e26d5" })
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
              configuration    = var.pipeline_action_configuration["candidate-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-candidate-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-candidate-portal-service" }
            },
          ]
        },
      ]
    }
    "cron_qa" = {
      name           = "cron-qa"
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
              configuration    = merge(var.pipeline_action_configuration["cron-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["cron-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-crons-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-crons-task-service-w2vzlgt9" }
            },
          ]
        },
      ]
    }
    "email_qa" = {
      name           = "email-qa"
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
              configuration    = merge(var.pipeline_action_configuration["email-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["email-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-email-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-email-service" }
            },
          ]
        },
      ]
    }
    "exotel_qa" = {
      name           = "exotel-qa"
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
              configuration    = merge(var.pipeline_action_configuration["exotel-qa/Source/Source"], { "BranchName" = "qa", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["exotel-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-exotel-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "exotel-calling-service" }
            },
          ]
        },
      ]
    }
    "frontend_qa" = {
      name           = "frontend-qa"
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
              configuration    = merge(var.pipeline_action_configuration["frontend-qa/Source/Source"], { "BranchName" = "qa", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/af4e6f28-da55-4065-90fb-14c9d37e26d5" })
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
              configuration    = var.pipeline_action_configuration["frontend-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-frontend-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-hr-QA-task-service" }
            },
          ]
        },
      ]
    }
    "interview_qa" = {
      name           = "interview-qa"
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
              configuration    = merge(var.pipeline_action_configuration["interview-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["interview-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-interview-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-interview-service" }
            },
          ]
        },
      ]
    }
    "profile_qa" = {
      name           = "profile-qa"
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
              configuration    = merge(var.pipeline_action_configuration["profile-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
            },
          ]
        },
        {
          name = "Approval"
          action = [
            {
              name             = "Appproval"
              category         = "Approval"
              owner            = "AWS"
              provider         = "Manual"
              version          = "1"
              run_order        = 1
              region           = "us-east-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["profile-qa/Approval/Appproval"]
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
              configuration    = { "ProjectName" = "talliant-job-profile-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-profile-v2" }
            },
          ]
        },
      ]
    }
    "screening_qa" = {
      name           = "screening-qa"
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
              configuration    = merge(var.pipeline_action_configuration["screening-qa/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["screening-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-screening-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-screening-service" }
            },
          ]
        },
      ]
    }
    "talliant_qa_proctoring_pipeline" = {
      name           = "talliant-qa-proctoring-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-us-east-1-talliant-qa-proctoring-pip"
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
              configuration    = merge(var.pipeline_action_configuration["talliant-qa-proctoring-pipeline/Source/Source"], { "BranchName" = "qa", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/da649bbe-6c0f-4a20-9d7d-70434559b6d2" })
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
              configuration    = merge(var.pipeline_action_configuration["talliant-qa-proctoring-pipeline/Build/Build"], { "ProjectName" = "talliant-qa-proctoring-build" })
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
              configuration    = var.pipeline_action_configuration["talliant-qa-proctoring-pipeline/Approval-Gate/Manual-Approval"]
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-qa-proctoring-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "whatsapp_qa" = {
      name           = "whatsapp-qa"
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
              configuration    = merge(var.pipeline_action_configuration["whatsapp-qa/Source/Source"], { "BranchName" = "qa", "ConnectionArn" = "arn:aws:codeconnections:us-east-1:${local.aws_account_id}:connection/9dddd70d-a22a-4a35-a56d-26721836de8c" })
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
              configuration    = var.pipeline_action_configuration["whatsapp-qa/Approval/Approval"]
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
              configuration    = { "ProjectName" = "talliant-whatsapp-bot-qa" }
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
              configuration    = { "ClusterName" = "talliantqa-ecs-cluster", "ServiceName" = "talliant-whatsapp-bot-service" }
            },
          ]
        },
      ]
    }
  }
}

module "qa_cicd" {
  source            = "../../../modules/cicd"
  adoption_approved = var.adoption_approved
  codebuild_project = local.codebuild_project
  codepipeline      = local.codepipeline
}

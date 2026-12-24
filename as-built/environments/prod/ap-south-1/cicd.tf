locals {
  codebuild_project = {
    "talliant_prod_tts_build" = {
      name           = "talliant-PROD-TTS-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-PROD-TTS-build-service-role"
      source_version = "prod"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/text_to_speech"
          buildspec = var.codebuild_buildspec["talliant-PROD-TTS-build"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "ARM_CONTAINER"
          compute_type                = "BUILD_GENERAL1_SMALL"
          image                       = local.platform_versions.codebuild.amazon_linux_arm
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
    "talliant_prod_egress_build" = {
      name           = "talliant-PROD-egress-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-PROD-egress-build-service-role"
      source_version = "prod"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/interview_recorder_egress"
          buildspec = var.codebuild_buildspec["talliant-PROD-egress-build"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "ARM_CONTAINER"
          compute_type                = "BUILD_GENERAL1_SMALL"
          image                       = local.platform_versions.codebuild.amazon_linux_arm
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
    "talliant_prod_interview_ui_build" = {
      name           = "talliant-PROD-interview-ui-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-PROD-interview-ui-build-service-role"
      source_version = "infra/prod-ui"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/Hr_Automation.git"
          buildspec = var.codebuild_buildspec["talliant-PROD-interview-ui-build"]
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
          image                       = local.platform_versions.codebuild.ubuntu
          privileged_mode             = false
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
    "talliant_prod_livekit_agent_build" = {
      name           = "talliant-PROD-livekit-agent-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-PROD-livekit-agent-build-service-role"
      source_version = "prod-space"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening/"
          buildspec = var.codebuild_buildspec["talliant-PROD-livekit-agent-build"]
        },
      ]
      artifacts = [
        {
          type = "NO_ARTIFACTS"
        },
      ]
      environment = [
        {
          type                        = "ARM_CONTAINER"
          compute_type                = "BUILD_GENERAL1_SMALL"
          image                       = local.platform_versions.codebuild.amazon_linux_arm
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
    "talliant_prod_chatbot" = {
      name           = "talliant-prod-chatbot"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-prod-chatbot-service-role"
      source_version = "prod"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantchatbot"
          buildspec = var.codebuild_buildspec["talliant-prod-chatbot"]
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
          image                       = local.platform_versions.codebuild.amazon_linux_x86
          privileged_mode             = false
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
    "talliantwebsite_prod" = {
      name           = "talliantwebsite-prod"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliantwebsite-prod-service-role"
      source_version = "Prod"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantweb"
          buildspec = var.codebuild_buildspec["talliantwebsite-prod"]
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
          image                       = local.platform_versions.codebuild.amazon_linux_x86
          privileged_mode             = false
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
  }

  codepipeline = {
    "talliant_prod_tts_pipeline" = {
      name           = "talliant-PROD-TTS-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-PROD-TTS-pipelin"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["develop"]] },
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              namespace        = "SourceVariables"
              configuration    = { "BranchName" = "prod", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/51a10939-b460-4381-8959-ef9da5d4fb66", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/text_to_speech", "OutputArtifactFormat" = "CODE_ZIP" }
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              namespace        = "BuildVariables"
              configuration    = { "ProjectName" = "talliant-PROD-TTS-build" }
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = { "CustomData" = "Please review the changes and approve" }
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              namespace        = "DeployVariables"
              configuration    = { "ClusterName" = "talliant-PROD-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-kokoro-tts-prod-service" }
            },
          ]
        },
      ]
    }
    "talliant_prod_chatbot_pipeline" = {
      name           = "talliant-prod-chatbot-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-prod-chatbot-pip"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-prod-chatbot-pipeline/Source/Source"], { "BranchName" = "prod", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/acffb9e5-f56a-4741-b892-4405fda85b42" })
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-prod-chatbot-pipeline/Build/Build"], { "ProjectName" = "talliant-prod-chatbot" })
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "Talliantweb-cluster", "ServiceName" = "talliant-prod-chatbot-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "talliant_prod_egress_pipeline" = {
      name           = "talliant-prod-egress-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-prod-egress-pipe"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["prod"]] },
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              namespace        = "SourceVariables"
              configuration    = { "BranchName" = "prod", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/007e23ec-96a2-4ff6-b765-15fe25e55dc9", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/interview_recorder_egress", "OutputArtifactFormat" = "CODE_ZIP" }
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              namespace        = "BuildVariables"
              configuration    = { "ProjectName" = "talliant-PROD-egress-build" }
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = { "CustomData" = "Please review the changes and approve" }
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              namespace        = "DeployVariables"
              configuration    = { "ClusterName" = "talliant-PROD-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-PROD-interview-recorder-egress-task-service" }
            },
          ]
        },
      ]
    }
    "talliant_prod_interview_agent_pipeline" = {
      name           = "talliant-prod-interview-agent-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/CodePipelineServiceRole-ap-south-1-talliant-prod-interview-agent"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-prod-interview-agent-pipeline/Source/Source"], { "BranchName" = "prod-space", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/ea482f1f-0d47-4e57-ae4d-109057f13299" })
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = { "ProjectName" = "talliant-PROD-livekit-agent-build" }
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = var.pipeline_action_configuration["talliant-prod-interview-agent-pipeline/Approval-Gate/Manual-Approval"]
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "talliant-PROD-ecs-cluster", "ServiceName" = "talliant-PROD-livekit-agent-task-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "talliant_prod_interview_ui_pipeline" = {
      name           = "talliant-prod-interview-ui-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-ui"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["interview-module-prod"]] },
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              namespace        = "SourceVariables"
              configuration    = { "BranchName" = "infra/prod-ui", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/7086b94d-d046-4a07-b009-215bf9d821a0", "DetectChanges" = "true", "FullRepositoryId" = "space-multimedia/Hr_Automation", "OutputArtifactFormat" = "CODE_ZIP" }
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              namespace        = "BuildVariables"
              configuration    = { "ProjectName" = "talliant-PROD-interview-ui-build" }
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = []
              configuration    = { "CustomData" = "Please review the changes and approve" }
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              namespace        = "DeployVariables"
              configuration    = { "ClusterName" = "talliant-PROD-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-PROD-interview-ui-task-service-sb1mfcxd" }
            },
          ]
        },
      ]
    }
    "talliant_web_prod_pipeline" = {
      name           = "talliant-web-prod-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-web-prod-pipelin"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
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
              region           = "ap-south-1"
              input_artifacts  = []
              output_artifacts = ["SourceArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-web-prod-pipeline/Source/Source"], { "BranchName" = "Prod", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/c3cb59f1-e700-4215-ae8a-2df986b08089" })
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
              region           = "ap-south-1"
              input_artifacts  = ["SourceArtifact"]
              output_artifacts = ["BuildArtifact"]
              configuration    = merge(var.pipeline_action_configuration["talliant-web-prod-pipeline/Build/Build"], { "ProjectName" = "talliantwebsite-prod" })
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
              region           = "ap-south-1"
              input_artifacts  = ["BuildArtifact"]
              output_artifacts = []
              configuration    = { "ClusterName" = "Talliantweb-cluster", "ServiceName" = "Talliantweb-Prod-task-service", "FileName" = "imagedefinitions.json" }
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

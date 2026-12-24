locals {
  codebuild_project = {
    "talliant_dev_tts_build" = {
      name           = "talliant-dev-TTS-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-dev-TTS-build-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/text_to_speech"
          buildspec = var.codebuild_buildspec["talliant-dev-TTS-build"]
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
    "talliant_dev_agent_build" = {
      name           = "talliant-dev-agent-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-dev-agent-build-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening"
          buildspec = var.codebuild_buildspec["talliant-dev-agent-build"]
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
    "talliant_dev_egress_build" = {
      name           = "talliant-dev-egress-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-dev-egress-build-service-role"
      source_version = "develop"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/interview_recorder_egress"
          buildspec = var.codebuild_buildspec["talliant-dev-egress-build"]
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
    "talliant_dev_interview_ui_build" = {
      name           = "talliant-dev-interview-ui-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-dev-interview-ui-build-service-role"
      source_version = "interview-module-dev"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/Hr_Automation/"
          buildspec = var.codebuild_buildspec["talliant-dev-interview-ui-build"]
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
    "talliant_dev_web" = {
      name           = "talliant-dev-web"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/talliant-web-role-dev"
      source_version = "registaration-popup"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/talliantweb"
          buildspec = var.codebuild_buildspec["talliant-dev-web"]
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
    "talliant_dev_tts_pipeline" = {
      name           = "talliant-dev-TTS-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-dev-TTS-pipeline"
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
              configuration    = { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/51a10939-b460-4381-8959-ef9da5d4fb66", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/text_to_speech", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-dev-TTS-build" }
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
              configuration    = { "ClusterName" = "livekit-interview-develop", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-kokoro-tts-dev-service" }
            },
          ]
        },
      ]
    }
    "talliant_dev_egress_pipeline" = {
      name           = "talliant-dev-egress-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-dev-egress-pipel"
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
              configuration    = { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/007e23ec-96a2-4ff6-b765-15fe25e55dc9", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/interview_recorder_egress", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "BuildspecOverride" = "egress/buildspec.yaml", "ProjectName" = "talliant-dev-egress-build" }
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
              configuration    = { "ClusterName" = "livekit-interview-develop", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-interview-recorder-egress-develop-service" }
            },
          ]
        },
      ]
    }
    "talliant_dev_interview_agent_pipeline" = {
      name           = "talliant-dev-interview-agent-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-dev-agent"
      pipeline_type  = "V2"
      execution_mode = "QUEUED"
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
              configuration    = { "BranchName" = "develop", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/0c314c47-5d3b-44ea-8e38-c0e67af2f3fe", "DetectChanges" = "true", "FullRepositoryId" = "space-multimedia/talliant-ats-screening", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-dev-agent-build" }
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
              configuration    = { "ClusterName" = "livekit-interview-develop", "FileName" = "imagedefinitions.json", "ServiceName" = "livekit-agent-develop-service" }
            },
          ]
        },
      ]
    }
    "talliant_dev_interview_ui_pipeline" = {
      name           = "talliant-dev-interview-ui-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-ui"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["interview-module-dev"]] },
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
              configuration    = { "BranchName" = "interview-module-dev", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/0c314c47-5d3b-44ea-8e38-c0e67af2f3fe", "DetectChanges" = "true", "FullRepositoryId" = "space-multimedia/Hr_Automation", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-dev-interview-ui-build" }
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
              configuration    = { "ClusterName" = "livekit-interview-develop", "FileName" = "imagedefinitions.json", "ServiceName" = "livekitui-develop-service" }
            },
          ]
        },
      ]
    }
    "talliant_web_dev_pipeline" = {
      name           = "talliant-web-dev-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-web-dev-pipeline"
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
              configuration    = merge(var.pipeline_action_configuration["talliant-web-dev-pipeline/Source/Source"], { "BranchName" = "registaration-popup", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/c3cb59f1-e700-4215-ae8a-2df986b08089" })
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
              configuration    = merge(var.pipeline_action_configuration["talliant-web-dev-pipeline/Build/Build"], { "ProjectName" = "talliant-dev-web" })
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
              configuration    = { "ClusterName" = "Talliantweb-cluster", "ServiceName" = "Talliantweb-dev-task-service", "FileName" = "imagedefinitions.json" }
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

locals {
  codebuild_project = {
    "talliant_qa_tts_build" = {
      name           = "talliant-qa-TTS-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-qa-TTS-build-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/text_to_speech"
          buildspec = var.codebuild_buildspec["talliant-qa-TTS-build"]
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
    "talliant_qa_agent_build" = {
      name           = "talliant-qa-agent-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-qa-agent-build-service-role"
      source_version = "livekit-agent-interview-integration"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant-ats-screening"
          buildspec = var.codebuild_buildspec["talliant-qa-agent-build"]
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
          environment_variable = [
            {
              name  = "ENCRYPTION_KEY"
              type  = "PLAINTEXT"
              value = var.codebuild_environment_values["talliant-qa-agent-build"]["ENCRYPTION_KEY"]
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
    "talliant_qa_egress_build" = {
      name           = "talliant-qa-egress-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-qa-egress-build-service-role"
      source_version = "staging"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/talliantspace/interview_recorder_egress"
          buildspec = var.codebuild_buildspec["talliant-qa-egress-build"]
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
    "talliant_qa_interview_ui_build" = {
      name           = "talliant-qa-interview-ui-build"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-talliant-qa-interview-ui-build-service-role"
      source_version = "interview-module-qa"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/Hr_Automation.git"
          buildspec = var.codebuild_buildspec["talliant-qa-interview-ui-build"]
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
  }

  codepipeline = {
    "talliant_qa_tts_pipeline" = {
      name           = "talliant-qa-TTS-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-qa-TTS-pipeline"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["staging"]] },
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
              configuration    = { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/51a10939-b460-4381-8959-ef9da5d4fb66", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/text_to_speech", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-qa-TTS-build" }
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
              configuration    = { "ClusterName" = "talliant-qa-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-kokoro-tts-qa-service" }
            },
          ]
        },
      ]
    }
    "talliant_qa_egress_pipeline" = {
      name           = "talliant-qa-egress-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-qa-egress-pipeli"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "codepipeline-ap-south-1-cecd3bdd2602-434b-bead-21c917fefa63"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["staging"]] },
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
              configuration    = { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/007e23ec-96a2-4ff6-b765-15fe25e55dc9", "DetectChanges" = "true", "FullRepositoryId" = "talliantspace/interview_recorder_egress", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-qa-egress-build" }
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
              configuration    = { "ClusterName" = "talliant-qa-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-qa-interview-recorder-egress-service" }
            },
          ]
        },
      ]
    }
    "talliant_qa_interview_agent_pipeline" = {
      name           = "talliant-qa-interview-agent-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-aget"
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
              configuration    = merge(var.pipeline_action_configuration["talliant-qa-interview-agent-pipeline/Source/Source"], { "BranchName" = "staging", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/4ab954ba-4a38-439d-b5aa-9ca36735d7ac" })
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
              configuration    = { "ProjectName" = "talliant-qa-agent-build" }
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
              configuration    = var.pipeline_action_configuration["talliant-qa-interview-agent-pipeline/Approval-Gate/Manual-Approval"]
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
              configuration    = { "ClusterName" = "talliant-qa-ecs-cluster", "ServiceName" = "talliant-qa-livekit-agent-task-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
    "talliant_qa_interview_ui_pipeline" = {
      name           = "talliant-qa-interview-ui-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-ui"
      pipeline_type  = "V2"
      execution_mode = "SUPERSEDED"
      artifact_store = [
        {
          type     = "S3"
          location = "talliant-qa-codepipeline-artifacts"
        },
      ]
      trigger = [
        { "provider_type" = "CodeStarSourceConnection", "source_action_name" = "Source", "branch_includes" = [["interview-module-qa"]] },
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
              configuration    = { "BranchName" = "interview-module", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/ea482f1f-0d47-4e57-ae4d-109057f13299", "DetectChanges" = "true", "FullRepositoryId" = "space-multimedia/Hr_Automation", "OutputArtifactFormat" = "CODE_ZIP" }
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
              configuration    = { "ProjectName" = "talliant-qa-interview-ui-build" }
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
              configuration    = { "CustomData" = "Please review the code changes and approve" }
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
              configuration    = { "ClusterName" = "talliant-qa-ecs-cluster", "FileName" = "imagedefinitions.json", "ServiceName" = "talliant-qa-interview-ui-svc" }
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

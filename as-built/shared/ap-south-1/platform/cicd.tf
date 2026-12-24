locals {
  codebuild_project = {
    "talliantwebsite_api" = {
      name           = "Talliantwebsite-api"
      service_role   = "arn:aws:iam::${local.aws_account_id}:role/service-role/codebuild-Talliantwebsite-api-service-role"
      source_version = "talliant_child"
      encryption_key = "arn:aws:kms:ap-south-1:${local.aws_account_id}:alias/aws/s3"
      build_timeout  = 60
      queued_timeout = 480
      tags           = {}
      source = [
        {
          type      = "GITHUB"
          location  = "https://github.com/space-multimedia/talliant"
          buildspec = var.codebuild_buildspec["Talliantwebsite-api"]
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
    "talliantapi_web_pipeline" = {
      name           = "Talliantapi-web-pipeline"
      role_arn       = "arn:aws:iam::${local.aws_account_id}:role/service-role/AWSCodePipelineServiceRole-ap-south-1-Talliantapi-web-pipeline"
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
              configuration    = merge(var.pipeline_action_configuration["Talliantapi-web-pipeline/Source/Source"], { "BranchName" = "talliant_child", "ConnectionArn" = "arn:aws:codeconnections:ap-south-1:${local.aws_account_id}:connection/93914426-1fd8-4732-a21c-d68856e69368" })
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
              configuration    = { "ProjectName" = "Talliantwebsite-api" }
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
              configuration    = { "ClusterName" = "Talliantweb-cluster", "ServiceName" = "Talliantweb-api-task-service", "FileName" = "imagedefinitions.json" }
            },
          ]
        },
      ]
    }
  }
}

module "shared_cicd" {
  source            = "../../../modules/cicd"
  adoption_approved = var.adoption_approved
  codebuild_project = local.codebuild_project
  codepipeline      = local.codepipeline
}

locals {
  iam_policy = {
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_frontend_qa_use1.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_prod_tts.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliantapi_web_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_api_web.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_interview_agent_aps1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-QA-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_qa_egress_aps1.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_use1_prod_proctoring.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_prod_egress.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-PROD-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_prod_tts_aps1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_prod_interview_agent.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_prod_interview_ui.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_dev_tts_aps1.json")
    }
    "codebuildbasepolicy_talliant_prod_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-prod-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_proctoring_use1.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_dev_egress.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_qa_tts.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_dev_tts.json")
    }
    "codebuildbasepolicy_talliant_dev_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_dev_interview_ui_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_qa_interview_agent.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_dev_interview_ui.json")
    }
    "codebuildbasepolicy_talliant_qa_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_tts_aps1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_prod_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliantwebsite-prod-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_website_prod_aps1.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_dev_interview_ui.json")
    }
    "codebuildbasepolicy_talliant_qa_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_agent_aps1.json")
    }
    "codebuildbasepolicy_talliant_web_role_dev_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-web-role-dev-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_web_role_dev_aps1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_webapi.json")
    }
    "codebuildbasepolicy_talliant_qa_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_egress_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_web_prod.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_api_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-Talliantwebsite-api-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_website_api_aps1.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_use1_dev_proctoring.json")
    }
    "codebuildbasepolicy_talliant_job_profile_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-job-profile-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_job_profile_use1.json")
    }
    "start_pipeline_execution_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "start-pipeline-execution-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/start_webapp_dev_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_web_dev.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_proctoring_build_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_dev_proctoring_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_proctoring_build_us_east_1_74790170167" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-prod-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_prod_proctoring_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_admin_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-admin-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_admin_dev_use1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_qa_interview_ui.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_dev_interview_agent.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_qa_tts.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_web_dev.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_use1_qa_proctoring.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_dev_interview_ui.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_prod_egress.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_webapp_dev.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_prod_chatbot.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_job_profile_dev_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwb_dev_prod_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliantwb-dev-prod-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_talliantwb_dev_prod_aps1.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_interview_ui_aps1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_qa_agent_aps1.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_prod_interview_agent.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_prod_interview_ui.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_prod_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_qa_interview_agent.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_dev_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_prod_interview_ui.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_use1_prod_proctoring.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_dev_egress.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_qa_tts_aps1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_frontend_dev_use1.json")
    }
    "codebuildbasepolicy_talliant_prod_chatbot_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-prod-chatbot-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_chatbot_aps1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_qa_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_web_dev.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_dev_interview_agent.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_prod_tts.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_dev_interview_agent.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_dev_interview_ui_aps1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_candidate_use1.json")
    }
    "codebuildbasepolicy_talliant_crons_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-crons-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_crons_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_proctoring_build_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_qa_proctoring_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_job_profile_qa_use1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_livekit_agent0build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-livekit-agent0build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_qa_livekit_agent0_aps1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_qa_interview_ui.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_qa_interview_agent.json")
    }
    "codebuildbasepolicy_talliant_dev_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_dev_agent_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_dev_egress.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_prod_interview_agent.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_qa_egress.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_prod_interview_ui_aps1.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_agent_build_qa_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-agent-build-qa-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_interview_agent_alt_aps1.json")
    }
    "codepipeline_ecrsource_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECRSource-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecrsource_aps1_webapp_dev.json")
    }
    "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_use1_qa_proctoring.json")
    }
    "codebuildbasepolicy_talliant_qa_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_proctoring_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_candidate_qa_use1.json")
    }
    "codebuildsecretsmanagerpolicy_talliant_automation_qa_us_east_1" = {
      name   = "CodeBuildSecretsManagerPolicy-talliant-automation-qa-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secrets_automation_qa_use1.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_api_web.json")
    }
    "codebuildbasepolicy_talliant_automation_qa_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-automation-qa-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_automation_qa_use1.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_use1_qa_proctoring.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_dev_tts.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_prod_chatbot.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_qa_interview_agent.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_dev_tts.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_qa_interview_ui.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_dev_egress.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_chatbot_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-prod-chatbot-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_prod_chatbot_aps1.json")
    }
    "codebuildbasepolicy_codebuild_talliant_automation_qa_service_role_new_us_east_1" = {
      name   = "CodeBuildBasePolicy-codebuild-talliant-automation-qa-service-role-new-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_automation_qa_new_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_frontend_use1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_webapp_dev.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_prod_interview_agent.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_livekit_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-livekit-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_prod_livekit_agent_aps1.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_qa_interview_ui.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_qa_agent.json")
    }
    "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_use1_prod_proctoring.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_qa_tts.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_qa_interview_agent_aps1.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_qa_tts.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_us_east_1_74790170167" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-interview-ui-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_qa_interview_ui_use1.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_webapi.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_dev_egress.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_qa_agent.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_dev_egress_aps1.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_web_prod.json")
    }
    "codebuildbasepolicy_talliant_prod_livekit_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-livekit-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_livekit_agent_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_webapp_dev.json")
    }
    "codepipeline_ecsdeploy_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeploy-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_use1_prod_proctoring.json")
    }
    "talliantlambdarolepolicy" = {
      name   = "talliantlambdarolepolicy"
      path   = "/"
      policy = file("${path.module}/policies/iam/talliantlambdarolepolicy_6a1cc2.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_web_prod.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_dev_interview_ui.json")
    }
    "talliant_prod_manual_interview_rolepolicy" = {
      name   = "talliant-PROD-manual-interview-rolePolicy"
      path   = "/"
      policy = file("${path.module}/policies/iam/prod_manual_interview_rolepolicy.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_use1_qa_proctoring.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_prod_interview_ui.json")
    }
    "codebuildbasepolicy_talliant_screening_dev_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-screening-dev-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_screening_dev_use1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliantweb_dev_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-Talliantweb-dev-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_webapp_dev_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_prod_chatbot.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_qa_interview_ui.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_prod_interview_agent.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_use1_prod_proctoring.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_qa_interview_ui_aps1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1_7479017016" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-interview-ui-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_qa_interview_ui_aps1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_job_profile_use1.json")
    }
    "codebuildbasepolicy_talliantwb_dev_prod_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliantwb-dev-prod-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_talliantwb_dev_prod_aps1.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_dev_interview_ui.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_prod_chatbot.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_web_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-web-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_dev_web_aps1.json")
    }
    "codebuildbasepolicy_talliant_dev_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_dev_tts_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_webapi.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_web_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-web-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_dev_web_aps1.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_webapi.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_qa_egress.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_dev_interview_agent.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_webapp_dev.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_prod_chatbot.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_qa_interview_agent.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_qa_egress.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_dev_agent_aps1.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_dev_interview_agent.json")
    }
    "codepipeline_codebuild_ap_south_1_talliantapi_web_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_api_web.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_test_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-test-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_job_profile_test_use1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_tts_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_dev_tts_aps1.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secret_auth_prod_egress_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_prod_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_prod_egress.json")
    }
    "codebuildbasepolicy_talliant_prod_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_interview_ui_aps1.json")
    }
    "codebuildbasepolicy_talliant_dev_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_dev_egress_aps1.json")
    }
    "talliant_app_sync_inline" = {
      name   = "Talliant_App_Sync_inline"
      path   = "/"
      policy = file("${path.module}/policies/iam/talliant_app_sync_inline_212c9c.json")
    }
    "codebuildbasepolicy_talliant_qa_livekit_agent0build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-livekit-agent0build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_qa_livekit_agent0_aps1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_prod_tts.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_prod_egress.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_aps1_webapi.json")
    }
    "codebuildbasepolicy_talliant_prod_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_tts_aps1.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_use1_dev_proctoring.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_prod_egress.json")
    }
    "codepipeline_ecsdeploy_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeploy-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_use1_qa_proctoring.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_prod_interview_ui.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_connect_aps1_qa_egress.json")
    }
    "codebuildbasepolicy_talliantwebsite_api_ap_south_1" = {
      name   = "CodeBuildBasePolicy-Talliantwebsite-api-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_website_api_aps1.json")
    }
    "codebuildbasepolicy_talliant_admin_dev_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-admin-dev-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_admin_dev_use1.json")
    }
    "codebuildsecretsmanagerpolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerPolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_secrets_qa_interview_agent_aps1.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_ecs_aps1_dev_tts.json")
    }
    "codebuildbasepolicy_talliant_prod_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_prod_egress_aps1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_aps1_qa_agent.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_passrole_aps1_qa_egress.json")
    }
    "codebuildbasepolicy_talliantwebsite_prod_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliantwebsite-prod-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_website_prod_aps1.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/pipeline_build_use1_dev_proctoring.json")
    }
    "codebuildbasepolicy_talliant_dev_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_base_dev_proctoring_use1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/build_connection_candidate_dev_use1.json")
    }
  }

  iam_role = {
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-agent"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_dev_agent.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-egress-pipel"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_dev_egress.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_dev_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-TTS-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_dev_tts.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-chatbot-pip"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_prod_chatbot.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-egress-pipe"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_prod_egress.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_prod_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-PROD-TTS-pipelin"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_prod_tts.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-egress-pipeli"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_qa_egress.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-aget"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_qa_interview_aget.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_qa_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-TTS-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_qa_tts.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_web_dev.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-prod-pipelin"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_web_prod.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliant-webapi-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_webapi.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliantapi-web-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_api_web.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliantweb-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_webapp_dev.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-dev-proctoring"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_use1_dev_proctoring.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-prod-proctoring"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_use1_prod_proctoring.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-qa-proctoring-pip"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_use1_qa_proctoring.json")
      tags                 = {}
    }
    "codebuild_talliant_admin_dev_service_role" = {
      name                 = "codebuild-talliant-admin-dev-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_admin_dev_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_automation_qa_service_role" = {
      name                 = "codebuild-talliant-automation-qa-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_automation_qa.json")
      tags                 = {}
    }
    "codebuild_talliant_automation_qa_service_role_new" = {
      name                 = "codebuild-talliant-automation-qa-service-role-new"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_automation_qa_new.json")
      tags                 = {}
    }
    "codebuild_talliant_crons_service_role" = {
      name                 = "codebuild-talliant-crons-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_crons_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_agent_build_service_role" = {
      name                 = "codebuild-talliant-dev-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_dev_agent.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_egress_build_service_role" = {
      name                 = "codebuild-talliant-dev-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_dev_egress.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-dev-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_dev_interview_ui.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-dev-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_dev_proctoring.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_tts_build_service_role" = {
      name                 = "codebuild-talliant-dev-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_dev_tts.json")
      tags                 = {}
    }
    "codebuild_talliant_job_profile_service_role" = {
      name                 = "codebuild-talliant-job-profile-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_job_profile_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_chatbot_service_role" = {
      name                 = "codebuild-talliant-prod-chatbot-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_chatbot.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_egress_build_service_role" = {
      name                 = "codebuild-talliant-PROD-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_egress.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-PROD-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_interview_ui.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role" = {
      name                 = "codebuild-talliant-PROD-livekit-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_livekit_agent.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-prod-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_proctoring.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_tts_build_service_role" = {
      name                 = "codebuild-talliant-PROD-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_prod_tts.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_agent_build_service_role" = {
      name                 = "codebuild-talliant-qa-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_agent.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_egress_build_service_role" = {
      name                 = "codebuild-talliant-qa-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_egress.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_agent_build_qa_service_role" = {
      name                 = "codebuild-talliant-qa-interview-agent-build-qa-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_interview_agent.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_agent_build_service_role" = {
      name                 = "codebuild-talliant-qa-interview-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_interview_agent_3af7c64.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-qa-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_interview_ui.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role" = {
      name                 = "codebuild-talliant-qa-livekit-agent0build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_livekit_agent0.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-qa-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_proctoring.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_tts_build_service_role" = {
      name                 = "codebuild-talliant-qa-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_qa_tts.json")
      tags                 = {}
    }
    "codebuild_talliant_screening_dev_service_role" = {
      name                 = "codebuild-talliant-screening-dev-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/build_screening_dev.json")
      tags                 = {}
    }
    "codebuild_talliantwb_dev_prod_service_role" = {
      name                 = "codebuild-talliantwb-dev-prod-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliantwb_dev_prod_service_role.json")
      tags                 = {}
    }
    "codebuild_talliantwebsite_api_service_role" = {
      name                 = "codebuild-Talliantwebsite-api-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliantwebsite_api_service_role.json")
      tags                 = {}
    }
    "codebuild_talliantwebsite_prod_service_role" = {
      name                 = "codebuild-talliantwebsite-prod-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliantwebsite_prod_service_role.json")
      tags                 = {}
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent" = {
      name                 = "CodePipelineServiceRole-ap-south-1-talliant-prod-interview-agent"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/pipeline_aps1_prod_interview_agent.json")
      tags                 = {}
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline" = {
      name                 = "cwe-role-ap-south-1-Talliantweb-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/cwe_role_aps1_webapp_dev.json")
      tags                 = {}
    }
    "lambda_ecs_kokoro_dev_scaler_role" = {
      name                 = "lambda-ecs-kokoro-dev-scaler-role"
      path                 = "/"
      description          = "Lambda calling firm slot API for pulling info on # of interviews"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/lambda_ecs_kokoro_dev_scaler_role.json")
      tags                 = {}
    }
    "nopstalliant" = {
      name                 = "nopstalliant"
      path                 = "/"
      description          = ""
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/nopstalliant.json")
      tags                 = {}
    }
    "switch_talliant_interview_dev_taskdef_role_espft80b" = {
      name                 = "switch-talliant-interview-dev-taskdef-role-espft80b"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/switch_interview_dev_taskdef_role_espft80b.json")
      tags                 = {}
    }
    "talliant_frimrmplan_schduler" = {
      name                 = "talliant-frimrmplan-schduler"
      path                 = "/"
      description          = ""
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliant_frimrmplan_schduler.json")
      tags                 = {}
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805" = {
      name                 = "Talliant-process-resume-upload-by-hr-dev-role-hh6bk805"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/resume_hr_dev_role_hh6bk805.json")
      tags                 = {}
    }
    "talliant_process_resume_upload_by_hr_prod_role_j9icfn09" = {
      name                 = "Talliant-process-resume-upload-by-hr-prod-role-j9icfn09"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/resume_hr_prod_role_j9icfn09.json")
      tags                 = {}
    }
    "talliant_prod_manual_interview_role" = {
      name                 = "talliant-PROD-manual-interview-role"
      path                 = "/"
      description          = ""
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliant_prod_manual_interview_role.json")
      tags                 = {}
    }
    "talliant_web_role_dev" = {
      name                 = "talliant-web-role-dev"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliant_web_role_dev.json")
      tags                 = {}
    }
    "talliantfirmsplanusage" = {
      name                 = "talliantfirmsplanusage"
      path                 = "/"
      description          = "Allows Lambda functions to call AWS services on your behalf."
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliantfirmsplanusage.json")
      tags                 = {}
    }
    "talliantqa_ecs_task_exec_role" = {
      name                 = "talliantqa-ecs-task-exec-role"
      path                 = "/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliantqa_ecs_task_exec_role.json")
      tags                 = { "Environment" = "talliantqa", "ManagedBy" = "terraform", "Owner" = "Vijay" }
    }
    "talliantqa_ecs_task_role" = {
      name                 = "talliantqa-ecs-task-role"
      path                 = "/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliantqa_ecs_task_role.json")
      tags                 = { "Owner" = "Vijay", "Environment" = "talliantqa", "ManagedBy" = "terraform" }
    }
    "talliant_switch_role" = {
      name                 = "talliant_switch_role"
      path                 = "/"
      description          = ""
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliant_switch_role.json")
      tags                 = {}
    }
  }

  iam_role_policy = {
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codeconnections_tts_dev" = {
      name     = "CodeConnections-TTS-Dev"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_dev_tts_connect.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_tts_s3_read_list" = {
      name     = "tts-s3-read-list"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_dev_tts_s3_read_list.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_talliant_prod_chatbot_policy" = {
      name     = "talliant-prod-chatbot-policy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_prod_chatbot.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codeconnect_prod_tts" = {
      name     = "codeconnect-prod-tts"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_prod_tts_codeconnect.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_tts_prod_s3_read" = {
      name     = "tts-prod-s3-read"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_prod_tts_s3_read.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codebuild_access" = {
      name     = "codebuild-access"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_qa_interview_agent_build.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codestarconnection" = {
      name     = "codestarconnection"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_qa_interview_agent_connection.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codeconnections_tts_qa" = {
      name     = "CodeConnections-TTS-QA"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_qa_tts_connect.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_tts_qa_policy" = {
      name     = "tts-qa-policy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_qa_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_piplinerole" = {
      name     = "piplinerole"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_web_dev_piplinerole.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codebuild_pipelinebuild" = {
      name     = "codebuild-pipelinebuild"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_web_prod_build_pipelinebuild.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploy_ap_south_1_ta" = {
      name     = "CodePipeline-ECSDeploy-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_web_prod_ecs_deploy_ta.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploywithpassroles_" = {
      name     = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_web_prod_ecs_passrole.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_ecr_ecspolicy" = {
      name     = "ecr-ecspolicy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_web_prod_ecr_ecspolicy.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codebuildtalliant" = {
      name     = "codebuildtalliant"
      role_key = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_webapp_dev_buildtalliant.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_codeconnections_ap_south" = {
      name     = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-web"
      role_key = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/pipeline_aps1_webapp_dev_connect.json")
    }
    "codebuild_talliant_admin_dev_service_role_custompolicy" = {
      name     = "custompolicy"
      role_key = "codebuild_talliant_admin_dev_service_role"
      policy   = file("${path.module}/policies/inline/build_admin_dev_custompolicy.json")
    }
    "codebuild_talliant_admin_dev_service_role_secretaddprofile" = {
      name     = "secretaddprofile"
      role_key = "codebuild_talliant_admin_dev_service_role"
      policy   = file("${path.module}/policies/inline/build_admin_dev_secretaddprofile.json")
    }
    "codebuild_talliant_dev_egress_build_service_role_talliant_egress_codebuild_ecraccess" = {
      name     = "talliant-egress-codebuild-ECRaccess"
      role_key = "codebuild_talliant_dev_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/build_dev_egress_ecraccess.json")
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_readdevenvsecrets" = {
      name     = "ReadDevEnvSecrets"
      role_key = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy   = file("${path.module}/policies/inline/build_dev_interview_ui_readdevenvsecrets.json")
    }
    "codebuild_talliant_dev_tts_build_service_role_talliant_dev_tts_build_srole" = {
      name     = "talliant-dev-tts-build-SRole"
      role_key = "codebuild_talliant_dev_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/build_dev_tts.json")
    }
    "codebuild_talliant_job_profile_service_role_jobprofilesecretaccess" = {
      name     = "jobprofilesecretaccess"
      role_key = "codebuild_talliant_job_profile_service_role"
      policy   = file("${path.module}/policies/inline/build_job_profile_jobprofilesecretaccess.json")
    }
    "codebuild_talliant_prod_chatbot_service_role_ecrauthroization" = {
      name     = "ecrauthroization"
      role_key = "codebuild_talliant_prod_chatbot_service_role"
      policy   = file("${path.module}/policies/inline/build_prod_chatbot_ecrauthroization.json")
    }
    "codebuild_talliant_prod_egress_build_service_role_talliant_egress_codebuild_ecraccess_prod" = {
      name     = "talliant-egress-codebuild-ECRaccess-PROD"
      role_key = "codebuild_talliant_prod_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/build_prod_egress_ecraccess.json")
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role_cloudwatchlogspolicy" = {
      name     = "CloudWatchLogsPolicy"
      role_key = "codebuild_talliant_prod_livekit_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/build_prod_livekit_agent_logs.json")
    }
    "codebuild_talliant_prod_tts_build_service_role_s3_build_tts_prod" = {
      name     = "s3-build-tts-prod"
      role_key = "codebuild_talliant_prod_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/build_prod_tts_s3.json")
    }
    "codebuild_talliant_prod_tts_build_service_role_tts_prod_build" = {
      name     = "tts-prod-build"
      role_key = "codebuild_talliant_prod_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/build_prod_tts.json")
    }
    "codebuild_talliant_qa_agent_build_service_role_codebuildsecretsaccess" = {
      name     = "CodeBuildSecretsAccess"
      role_key = "codebuild_talliant_qa_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_agent_buildsecretsaccess.json")
    }
    "codebuild_talliant_qa_egress_build_service_role_talliant_egress_codebuild_ecraccess_qa" = {
      name     = "talliant-egress-codebuild-ECRaccess-QA"
      role_key = "codebuild_talliant_qa_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_egress_ecraccess.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codebuildecrloginfix" = {
      name     = "CodeBuildECRLoginFix"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_interview_agent_buildecrloginfix.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codepipelinepassrole" = {
      name     = "CodePipelinePassRole"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_interview_agent_passrole.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_talliant_qa_secretsmanagerpolicy" = {
      name     = "talliant-qa-secretsmanagerPolicy"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_interview_agent_secrets.json")
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_talliant_qa_ecr" = {
      name     = "talliant-qa-ecr"
      role_key = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_interview_ui_ecr.json")
    }
    "codebuild_talliant_qa_tts_build_service_role_qa_tts" = {
      name     = "qa-tts"
      role_key = "codebuild_talliant_qa_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_tts.json")
    }
    "codebuild_talliant_qa_tts_build_service_role_tts_qa_build" = {
      name     = "tts-qa-build"
      role_key = "codebuild_talliant_qa_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/build_qa_tts_access.json")
    }
    "codebuild_talliantwebsite_prod_service_role_codebuild_ecrpermission" = {
      name     = "codebuild-ecrpermission"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/build_website_prod_ecr.json")
    }
    "codebuild_talliantwebsite_prod_service_role_start_pipeline_execution_ap_south_1_talliantweb_prod_pip" = {
      name     = "start-pipeline-execution-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/build_website_prod_start_webapp_aps1.json")
    }
    "codebuild_talliantwebsite_prod_service_role_talliantwebsite_prodpolicy" = {
      name     = "Talliantwebsite-prodpolicy"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/build_website_prod_prodpolicy.json")
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_awscodepipline_talliantweb_role" = {
      name     = "awscodepipline-talliantweb-role"
      role_key = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/cwe_role_aps1_webapp_dev_awscodepipline.json")
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_codebuild_ecrpermission" = {
      name     = "codebuild-ecrpermission"
      role_key = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/cwe_role_aps1_webapp_dev_build_ecr.json")
    }
    "lambda_ecs_kokoro_dev_scaler_role_lambda_ecs_kokoro_dev_scaler_role" = {
      name     = "lambda-ecs-kokoro-dev-scaler-role"
      role_key = "lambda_ecs_kokoro_dev_scaler_role"
      policy   = file("${path.module}/policies/inline/lambda_kokoro_dev_scaler_role.json")
    }
    "nopstalliant_nopstalliantread" = {
      name     = "nopstalliantread"
      role_key = "nopstalliant"
      policy   = file("${path.module}/policies/inline/nopstalliant_nopstalliantread.json")
    }
    "switch_talliant_interview_dev_taskdef_role_espft80b_ecs_lambda_taskdef_update_policy" = {
      name     = "ecs-lambda-taskdef-update-policy"
      role_key = "switch_talliant_interview_dev_taskdef_role_espft80b"
      policy   = file("${path.module}/policies/inline/switch_dev_taskdef_ecs_lambda.json")
    }
    "talliant_frimrmplan_schduler_talliant_firmplan_schduler_policy" = {
      name     = "talliant-firmplan-schduler-policy"
      role_key = "talliant_frimrmplan_schduler"
      policy   = file("${path.module}/policies/inline/frimrmplan_schduler_firmplan.json")
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_lamda_ec2" = {
      name     = "LAmda-ec2"
      role_key = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy   = file("${path.module}/policies/inline/resume_hr_dev_role_hh6bk805_lambda_ec2.json")
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_s3microsoftblob" = {
      name     = "s3microsoftblob"
      role_key = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy   = file("${path.module}/policies/inline/resume_hr_dev_role_hh6bk805_s3microsoftblob.json")
    }
    "talliant_web_role_dev_codebuild_ecr_access_policy" = {
      name     = "Codebuild-ecr-access-policy"
      role_key = "talliant_web_role_dev"
      policy   = file("${path.module}/policies/inline/web_role_dev_build_ecr_access.json")
    }
    "talliant_web_role_dev_stspassrole" = {
      name     = "stspassrole"
      role_key = "talliant_web_role_dev"
      policy   = file("${path.module}/policies/inline/talliant_web_role_dev_stspassrole.json")
    }
    "talliantqa_ecs_task_exec_role_custompolicy" = {
      name     = "custompolicy"
      role_key = "talliantqa_ecs_task_exec_role"
      policy   = file("${path.module}/policies/inline/talliantqa_ecs_task_exec_role_custompolicy.json")
    }
    "talliantqa_ecs_task_role_custom" = {
      name     = "custom"
      role_key = "talliantqa_ecs_task_role"
      policy   = file("${path.module}/policies/inline/talliantqa_ecs_task_role_custom.json")
    }
  }

  iam_role_policy_attachment = {
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent_awscodepipelineservicerole_ap_south_1_talli" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_agent"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent_codepipeline_ecsdeploywithpassroles_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_agent"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent_codepipeline_codebuild_ap_south_1_talliant_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_agent"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_dev_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent_codepipeline_codeconnections_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_agent"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent_codepipeline_ecsdeploy_ap_south_1_talliant_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_agent"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_dev_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_dev_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_dev_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_dev_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_dev_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_dev_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_dev_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_prod_chatbot_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_chatbot_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_prod_chatbot_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_prod_chatbot_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_prod_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_prod_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_prod_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_codepipeline_codebuild_ap_south_1_t" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_prod_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_codepipeline_codeconnections_ap_sou" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_awscodepipelineservicerole_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_codepipeline_ecsdeploywithpassroles" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_codepipeline_ecsdeploy_ap_south_1_t" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_prod_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_prod_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_prod_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_qa_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_qa_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli_codepipeline_ecsdeploy_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_qa_egress_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_amazonecs_fullaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_awscodebuilddeveloperaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy_arn = "arn:aws:iam::aws:policy/AWSCodeBuildDeveloperAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_awscodepipelineservicerole_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_agent_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_codepipeline_codebuild_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_qa_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_codepipeline_ecsdeploy_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_awscodepipelineservicerole_ap_south_1" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_codepipeline_codeconnections_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_qa_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_codepipeline_ecsdeploywithpassroles_a" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_ui_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codepipeline_ecsdeploywithpassroles_a" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codepipeline_codebuild_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_qa_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codepipeline_codeconnections_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_qa_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codepipeline_ecsdeploy_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_qa_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_awscodepipelineservicerole_ap_south_1" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_amazonecs_fullaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_web_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_web_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_amazonec2containerregistryfullaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_amazonec2containerregistrypoweruser" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_amazonecs_fullaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_codeconnections_ap_sout" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_web_prod_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_awscodepipelineservicerole_ap_south_" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_codebuild_ap_south_1_ta" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_web_prod_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_codepipeline_ecsdeploy_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_webapi_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_codepipeline_codebuild_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_webapi_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_codepipeline_ecsdeploywithpassroles_a" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_webapi_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_codepipeline_codeconnections_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_webapi_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_awscodepipelineservicerole_ap_south_1" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline_codepipeline_codebuild_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliantapi_web_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline_awscodepipelineservicerole_ap_south_1" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline_codepipeline_codeconnections_ap_south" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliantapi_web_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_amazonec2containerregistryfullaccess" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_amazonec2containerregistrypoweruser" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_ecsdeploy_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliantweb_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_ecsdeploywithpassroles_a" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliantweb_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_awscodepipelineservicerole_ap_south_1" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_codebuild_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "codepipeline_codebuild_ap_south_1_talliantweb_dev_pipeline"
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_ecrsource_ap_south_1_tal" = {
      role_key   = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "codepipeline_ecrsource_ap_south_1_talliantweb_dev_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_iamfullaccess" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring"
      policy_arn = "arn:aws:iam::aws:policy/IAMFullAccess"
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_amazonecs_fullaccess" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_codepipeline_codebuild_us_east_1_tallia" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring"
      policy_key = "codepipeline_codebuild_us_east_1_talliant_dev_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_awscodepipelineservicerole_us_east_1_ta" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring"
      policy_key = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_codepipeline_codeconnections_us_east_1_" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring"
      policy_key = "codepipeline_codeconnections_us_east_1_talliant_dev_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_codepipeline_ecsdeploywithpassroles_us" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring"
      policy_key = "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_prod_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_codepipeline_ecsdeploy_us_east_1_talli" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring"
      policy_key = "codepipeline_ecsdeploy_us_east_1_talliant_prod_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_awscodepipelineservicerole_us_east_1_t" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring"
      policy_key = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_codepipeline_codeconnections_us_east_1" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring"
      policy_key = "codepipeline_codeconnections_us_east_1_talliant_prod_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_codepipeline_codebuild_us_east_1_talli" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring"
      policy_key = "codepipeline_codebuild_us_east_1_talliant_prod_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip_codepipeline_ecsdeploywithpassroles_" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip"
      policy_key = "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_qa_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip_codepipeline_ecsdeploy_us_east_1_tal" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip"
      policy_key = "codepipeline_ecsdeploy_us_east_1_talliant_qa_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip_codepipeline_codebuild_us_east_1_tal" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip"
      policy_key = "codepipeline_codebuild_us_east_1_talliant_qa_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip_awscodepipelineservicerole_us_east_1" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip"
      policy_key = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pipeline"
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip_codepipeline_codeconnections_us_east" = {
      role_key   = "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip"
      policy_key = "codepipeline_codeconnections_us_east_1_talliant_qa_proctoring_pipeline"
    }
    "codebuild_talliant_admin_dev_service_role_administratoraccess" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
    }
    "codebuild_talliant_admin_dev_service_role_amazonecs_fullaccess" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "codebuild_talliant_admin_dev_service_role_amazons3fullaccess" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
    }
    "codebuild_talliant_admin_dev_service_role_awssecretsmanagerclientreadonlyaccess" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AWSSecretsManagerClientReadOnlyAccess"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildbasepolicy_talliant_admin_dev_us_east_1" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildbasepolicy_talliant_admin_dev_us_east_1"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_c" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_f" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_dev_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_f_54bac65e" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_qa_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildsecretsmanagersourcecredentialspolicy_talliant_qa" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_livekit_agent0build_ap_south_1"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_j" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_qa_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_j_b0d95fe9" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_c_4c483deb" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_qa_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_c_a8c61e2a" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_dev_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_a" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_admin_dev_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_j_16f4c67b" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_dev_us_east_1_747901701678"
    }
    "codebuild_talliant_admin_dev_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant_f_1d5e4cbf" = {
      role_key   = "codebuild_talliant_admin_dev_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_us_east_1_747901701678"
    }
    "codebuild_talliant_automation_qa_service_role_codebuildsecretsmanagerpolicy_talliant_automation_qa_u" = {
      role_key   = "codebuild_talliant_automation_qa_service_role"
      policy_key = "codebuildsecretsmanagerpolicy_talliant_automation_qa_us_east_1"
    }
    "codebuild_talliant_automation_qa_service_role_codebuildbasepolicy_talliant_automation_qa_us_east_1" = {
      role_key   = "codebuild_talliant_automation_qa_service_role"
      policy_key = "codebuildbasepolicy_talliant_automation_qa_us_east_1"
    }
    "codebuild_talliant_automation_qa_service_role_new_codebuildbasepolicy_codebuild_talliant_automation_" = {
      role_key   = "codebuild_talliant_automation_qa_service_role_new"
      policy_key = "codebuildbasepolicy_codebuild_talliant_automation_qa_service_role_new_us_east_1"
    }
    "codebuild_talliant_crons_service_role_codebuildbasepolicy_talliant_crons_us_east_1" = {
      role_key   = "codebuild_talliant_crons_service_role"
      policy_key = "codebuildbasepolicy_talliant_crons_us_east_1"
    }
    "codebuild_talliant_dev_agent_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_dev_agent_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_dev_agent_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_dev_agent_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_dev_agent_build_service_role_codebuildbasepolicy_talliant_dev_agent_build_ap_sout" = {
      role_key   = "codebuild_talliant_dev_agent_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_dev_agent_build_ap_south_1"
    }
    "codebuild_talliant_dev_agent_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_talli" = {
      role_key   = "codebuild_talliant_dev_agent_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_agent_build_ap_south_1"
    }
    "codebuild_talliant_dev_egress_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_dev_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_dev_egress_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_dev_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_dev_egress_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_tall" = {
      role_key   = "codebuild_talliant_dev_egress_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_egress_build_ap_south_1"
    }
    "codebuild_talliant_dev_egress_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_tall_389fe789" = {
      role_key   = "codebuild_talliant_dev_egress_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_egress_build_ap_south_1"
    }
    "codebuild_talliant_dev_egress_build_service_role_codebuildbasepolicy_talliant_dev_egress_build_ap_so" = {
      role_key   = "codebuild_talliant_dev_egress_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_dev_egress_build_ap_south_1"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_secretsmanagerreadwrite" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_amazons3fullaccess" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_codebuildsecretsmanagersourcecredentialspolic" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_codebuildbasepolicy_talliant_dev_interview_ui" = {
      role_key   = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_dev_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_dev_proctoring_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_dev_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_dev_proctoring_build_service_role_codebuildbasepolicy_talliant_dev_proctoring_bui" = {
      role_key   = "codebuild_talliant_dev_proctoring_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_dev_proctoring_build_us_east_1"
    }
    "codebuild_talliant_dev_proctoring_build_service_role_codebuildcodeconnectionssourcecredentialspolicy" = {
      role_key   = "codebuild_talliant_dev_proctoring_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_proctoring_build_us_east_1_747901701678"
    }
    "codebuild_talliant_dev_tts_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_tallian" = {
      role_key   = "codebuild_talliant_dev_tts_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_tts_build_ap_south_1"
    }
    "codebuild_talliant_dev_tts_build_service_role_codebuildcodeconnectionssourcecredentialspolicy_tallia" = {
      role_key   = "codebuild_talliant_dev_tts_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_tts_build_ap_south_1_747901701678"
    }
    "codebuild_talliant_dev_tts_build_service_role_codebuildbasepolicy_talliant_dev_tts_build_ap_south_1" = {
      role_key   = "codebuild_talliant_dev_tts_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_dev_tts_build_ap_south_1"
    }
    "codebuild_talliant_job_profile_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_job_profile_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_job_profile_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant" = {
      role_key   = "codebuild_talliant_job_profile_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_test_us_east_1_747901701678"
    }
    "codebuild_talliant_job_profile_service_role_codebuildbasepolicy_talliant_job_profile_us_east_1" = {
      role_key   = "codebuild_talliant_job_profile_service_role"
      policy_key = "codebuildbasepolicy_talliant_job_profile_us_east_1"
    }
    "codebuild_talliant_prod_chatbot_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_prod_chatbot_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_prod_chatbot_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_prod_chatbot_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_prod_chatbot_service_role_codebuildbasepolicy_talliant_prod_chatbot_ap_south_1" = {
      role_key   = "codebuild_talliant_prod_chatbot_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_chatbot_ap_south_1"
    }
    "codebuild_talliant_prod_chatbot_service_role_codebuildcodeconnectionssourcecredentialspolicy_tallian" = {
      role_key   = "codebuild_talliant_prod_chatbot_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_chatbot_ap_south_1_747901701678"
    }
    "codebuild_talliant_prod_egress_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_prod_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_prod_egress_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_prod_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_prod_egress_build_service_role_codebuildbasepolicy_talliant_prod_egress_build_ap_" = {
      role_key   = "codebuild_talliant_prod_egress_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_egress_build_ap_south_1"
    }
    "codebuild_talliant_prod_egress_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_tal" = {
      role_key   = "codebuild_talliant_prod_egress_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_egress_build_ap_south_1"
    }
    "codebuild_talliant_prod_interview_ui_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_prod_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_prod_interview_ui_build_service_role_codebuildbasepolicy_talliant_prod_interview_" = {
      role_key   = "codebuild_talliant_prod_interview_ui_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_prod_interview_ui_build_service_role_codebuildsecretsmanagersourcecredentialspoli" = {
      role_key   = "codebuild_talliant_prod_interview_ui_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_prod_livekit_agent_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role_codebuildbasepolicy_talliant_prod_livekit_a" = {
      role_key   = "codebuild_talliant_prod_livekit_agent_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_livekit_agent_build_ap_south_1"
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role_codebuildsecretsmanagersourcecredentialspol" = {
      role_key   = "codebuild_talliant_prod_livekit_agent_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_livekit_agent_build_ap_south_1"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_amazonec2containerregistryfullaccess" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_amazonecs_fullaccess" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_amazonec2containerregistryreadonly" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_codebuildcodeconnectionssourcecredentialspolic" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_proctoring_build_us_east_1_74790170167"
    }
    "codebuild_talliant_prod_proctoring_build_service_role_codebuildbasepolicy_talliant_prod_proctoring_b" = {
      role_key   = "codebuild_talliant_prod_proctoring_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_proctoring_build_us_east_1"
    }
    "codebuild_talliant_prod_tts_build_service_role_codebuildbasepolicy_talliant_prod_tts_build_ap_south_" = {
      role_key   = "codebuild_talliant_prod_tts_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_prod_tts_build_ap_south_1"
    }
    "codebuild_talliant_prod_tts_build_service_role_codebuildcodeconnectionssourcecredentialspolicy_talli" = {
      role_key   = "codebuild_talliant_prod_tts_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_tts_build_ap_south_1_747901701678"
    }
    "codebuild_talliant_qa_agent_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_qa_agent_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_qa_agent_build_service_role_codebuildbasepolicy_talliant_qa_agent_build_ap_south_" = {
      role_key   = "codebuild_talliant_qa_agent_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_agent_build_ap_south_1"
    }
    "codebuild_talliant_qa_egress_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_qa_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_qa_egress_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_qa_egress_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_qa_egress_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_talli" = {
      role_key   = "codebuild_talliant_qa_egress_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_egress_build_ap_south_1"
    }
    "codebuild_talliant_qa_egress_build_service_role_codebuildbasepolicy_talliant_qa_egress_build_ap_sout" = {
      role_key   = "codebuild_talliant_qa_egress_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_egress_build_ap_south_1"
    }
    "codebuild_talliant_qa_egress_build_service_role_codebuildsecretsmanagersourcecredentialspolicy_talli_7a97ad3b" = {
      role_key   = "codebuild_talliant_qa_egress_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_egress_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_agent_build_qa_service_role_codebuildbasepolicy_talliant_qa_intervie" = {
      role_key   = "codebuild_talliant_qa_interview_agent_build_qa_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_interview_agent_build_qa_ap_south_1"
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codebuildbasepolicy_talliant_qa_interview_a" = {
      role_key   = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_interview_agent_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codebuildsecretsmanagerpolicy_talliant_qa_i" = {
      role_key   = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy_key = "codebuildsecretsmanagerpolicy_talliant_qa_interview_agent_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codebuildsecretsmanagersourcecredentialspol" = {
      role_key   = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_agent_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_secretsmanagerreadwrite" = {
      role_key   = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/SecretsManagerReadWrite"
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_codebuildcodeconnectionssourcecredentialspolic" = {
      role_key   = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_us_east_1_74790170167"
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_codebuildsecretsmanagersourcecredentialspolicy" = {
      role_key   = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_codebuildbasepolicy_talliant_qa_interview_ui_b" = {
      role_key   = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_interview_ui_build_ap_south_1"
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_codebuildcodeconnectionssourcecredentialspolic_a095d35b" = {
      role_key   = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1_7479017016"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_awscodestarfullaccess" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AWSCodeStarFullAccess"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_amazons3fullaccess" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_codebuildsecretsmanagersourcecredentialspolic" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_livekit_agent0build_ap_south_1"
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role_codebuildbasepolicy_talliant_qa_livekit_agent" = {
      role_key   = "codebuild_talliant_qa_livekit_agent0build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_livekit_agent0build_ap_south_1"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_amazonec2containerregistryfullaccess" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_cloudwatchlogsfullaccess" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_amazonecs_fullaccess" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_codebuildcodeconnectionssourcecredentialspolicy_" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_proctoring_build_us_east_1_747901701678"
    }
    "codebuild_talliant_qa_proctoring_build_service_role_codebuildbasepolicy_talliant_qa_proctoring_build" = {
      role_key   = "codebuild_talliant_qa_proctoring_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_proctoring_build_us_east_1"
    }
    "codebuild_talliant_qa_tts_build_service_role_codebuildcodeconnectionssourcecredentialspolicy_tallian" = {
      role_key   = "codebuild_talliant_qa_tts_build_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_tts_build_ap_south_1_747901701678"
    }
    "codebuild_talliant_qa_tts_build_service_role_codebuildbasepolicy_talliant_qa_tts_build_ap_south_1" = {
      role_key   = "codebuild_talliant_qa_tts_build_service_role"
      policy_key = "codebuildbasepolicy_talliant_qa_tts_build_ap_south_1"
    }
    "codebuild_talliant_screening_dev_service_role_codebuildbasepolicy_talliant_screening_dev_us_east_1" = {
      role_key   = "codebuild_talliant_screening_dev_service_role"
      policy_key = "codebuildbasepolicy_talliant_screening_dev_us_east_1"
    }
    "codebuild_talliantwb_dev_prod_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliantw" = {
      role_key   = "codebuild_talliantwb_dev_prod_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliantwb_dev_prod_ap_south_1_747901701678"
    }
    "codebuild_talliantwb_dev_prod_service_role_codebuildbasepolicy_talliantwb_dev_prod_ap_south_1" = {
      role_key   = "codebuild_talliantwb_dev_prod_service_role"
      policy_key = "codebuildbasepolicy_talliantwb_dev_prod_ap_south_1"
    }
    "codebuild_talliantwebsite_api_service_role_amazonec2containerregistryfullaccess" = {
      role_key   = "codebuild_talliantwebsite_api_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "codebuild_talliantwebsite_api_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliantwebsite_api_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliantwebsite_api_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliantw" = {
      role_key   = "codebuild_talliantwebsite_api_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_api_ap_south_1_747901701678"
    }
    "codebuild_talliantwebsite_api_service_role_codebuildbasepolicy_talliantwebsite_api_ap_south_1" = {
      role_key   = "codebuild_talliantwebsite_api_service_role"
      policy_key = "codebuildbasepolicy_talliantwebsite_api_ap_south_1"
    }
    "codebuild_talliantwebsite_prod_service_role_amazonec2containerregistryfullaccess" = {
      role_key   = "codebuild_talliantwebsite_prod_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "codebuild_talliantwebsite_prod_service_role_amazonec2containerregistrypoweruser" = {
      role_key   = "codebuild_talliantwebsite_prod_service_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "codebuild_talliantwebsite_prod_service_role_codebuildcodeconnectionssourcecredentialspolicy_talliant" = {
      role_key   = "codebuild_talliantwebsite_prod_service_role"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_prod_ap_south_1_747901701678"
    }
    "codebuild_talliantwebsite_prod_service_role_codebuildbasepolicy_talliantwebsite_prod_ap_south_1" = {
      role_key   = "codebuild_talliantwebsite_prod_service_role"
      policy_key = "codebuildbasepolicy_talliantwebsite_prod_ap_south_1"
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent_awscodepipelineservicerole_ap_south" = {
      role_key   = "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent"
      policy_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_agent_pipeline"
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent_codepipeline_codeconnections_ap_sou" = {
      role_key   = "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent"
      policy_key = "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_agent_pipeline"
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent_codepipeline_codebuild_ap_south_1_t" = {
      role_key   = "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent"
      policy_key = "codepipeline_codebuild_ap_south_1_talliant_prod_interview_agent_pipeline"
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent_codepipeline_ecsdeploywithpassroles" = {
      role_key   = "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent"
      policy_key = "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_agent_pipeline"
    }
    "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent_codepipeline_ecsdeploy_ap_south_1_t" = {
      role_key   = "codepipelineservicerole_ap_south_1_talliant_prod_interview_agent"
      policy_key = "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_agent_pipeline"
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_amazonec2containerregistrypoweruser" = {
      role_key   = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_start_pipeline_execution_ap_south_1_talliantweb_dev_pip" = {
      role_key   = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy_key = "start_pipeline_execution_ap_south_1_talliantweb_dev_pipeline"
    }
    "lambda_ecs_kokoro_dev_scaler_role_awssecretsmanagerclientreadonlyaccess" = {
      role_key   = "lambda_ecs_kokoro_dev_scaler_role"
      policy_arn = "arn:aws:iam::aws:policy/AWSSecretsManagerClientReadOnlyAccess"
    }
    "nopstalliant_readonlyaccess" = {
      role_key   = "nopstalliant"
      policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
    }
    "switch_talliant_interview_dev_taskdef_role_espft80b_awslambdabasicexecutionrole_97f9c86c_e5b5_40f0_b" = {
      role_key   = "switch_talliant_interview_dev_taskdef_role_espft80b"
      policy_arn = "arn:aws:iam::${local.aws_account_id}:policy/service-role/AWSLambdaBasicExecutionRole-97f9c86c-e5b5-40f0-b732-1bd7eaac379f"
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_awslambdabasicexecutionrole" = {
      role_key   = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_awslambda_fullaccess" = {
      role_key   = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy_arn = "arn:aws:iam::aws:policy/AWSLambda_FullAccess"
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_awslambdabasicexecutionrole_007e271f_e660_4de" = {
      role_key   = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy_arn = "arn:aws:iam::${local.aws_account_id}:policy/service-role/AWSLambdaBasicExecutionRole-007e271f-e660-4de6-b961-dbd56cf4540c"
    }
    "talliant_process_resume_upload_by_hr_prod_role_j9icfn09_awslambdabasicexecutionrole_09590f18_5010_4f" = {
      role_key   = "talliant_process_resume_upload_by_hr_prod_role_j9icfn09"
      policy_arn = "arn:aws:iam::${local.aws_account_id}:policy/service-role/AWSLambdaBasicExecutionRole-09590f18-5010-4faf-a941-3ba802eb3c8e"
    }
    "talliant_prod_manual_interview_role_awslambdavpcaccessexecutionrole" = {
      role_key   = "talliant_prod_manual_interview_role"
      policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
    }
    "talliant_prod_manual_interview_role_awslambdabasicexecutionrole" = {
      role_key   = "talliant_prod_manual_interview_role"
      policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
    }
    "talliant_prod_manual_interview_role_talliant_prod_manual_interview_rolepolicy" = {
      role_key   = "talliant_prod_manual_interview_role"
      policy_key = "talliant_prod_manual_interview_rolepolicy"
    }
    "talliant_web_role_dev_amazonec2containerregistryfullaccess" = {
      role_key   = "talliant_web_role_dev"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess"
    }
    "talliant_web_role_dev_amazonec2containerregistrypoweruser" = {
      role_key   = "talliant_web_role_dev"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
    }
    "talliant_web_role_dev_codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_web_ap_south_1_74" = {
      role_key   = "talliant_web_role_dev"
      policy_key = "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_web_ap_south_1_747901701678"
    }
    "talliant_web_role_dev_codebuildsecretsmanagersourcecredentialspolicy_talliantweb_dev_ap_south_1" = {
      role_key   = "talliant_web_role_dev"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliantweb_dev_ap_south_1"
    }
    "talliant_web_role_dev_codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_web_ap_south_1" = {
      role_key   = "talliant_web_role_dev"
      policy_key = "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_web_ap_south_1"
    }
    "talliant_web_role_dev_codebuildbasepolicy_talliant_web_role_dev_ap_south_1" = {
      role_key   = "talliant_web_role_dev"
      policy_key = "codebuildbasepolicy_talliant_web_role_dev_ap_south_1"
    }
    "talliantfirmsplanusage_talliantlambdarolepolicy" = {
      role_key   = "talliantfirmsplanusage"
      policy_key = "talliantlambdarolepolicy"
    }
    "talliantqa_ecs_task_exec_role_amazonecstaskexecutionrolepolicy" = {
      role_key   = "talliantqa_ecs_task_exec_role"
      policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
    }
    "talliantqa_ecs_task_exec_role_administratoraccess" = {
      role_key   = "talliantqa_ecs_task_exec_role"
      policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
    }
    "talliantqa_ecs_task_exec_role_amazonec2containerregistryreadonly" = {
      role_key   = "talliantqa_ecs_task_exec_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
    }
    "talliantqa_ecs_task_role_amazonssmmanagedinstancecore" = {
      role_key   = "talliantqa_ecs_task_role"
      policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    }
    "talliant_switch_role_administratoraccess" = {
      role_key   = "talliant_switch_role"
      policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
    }
  }
}

module "shared_iam" {
  source                     = "../../../modules/iam"
  adoption_approved          = var.adoption_approved
  iam_policy                 = local.iam_policy
  iam_role                   = local.iam_role
  iam_role_policy            = local.iam_role_policy
  iam_role_policy_attachment = local.iam_role_policy_attachment
}

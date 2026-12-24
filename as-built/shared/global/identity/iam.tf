locals {
  iam_policy = {
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_qa_us_east_1_747901701678_c8b041.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipeline_a989af.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliantapi_web_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliantapi_web_pipeline_5414ee.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_interview_agent_build_ap_south_1_85d0c7.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-QA-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_egress_build_ap_south_1_3fcbf5.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_us_east_1_talliant_prod_proctoring_pipeline_eafd44.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_egress_pipeline_be7773.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-PROD-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_tts_build_ap_south_1_747901701678_a13f24.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_agent_pipeline_e12d39.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_ui_pipeline_6cd07f.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_tts_build_ap_south_1_747901701678_1be4f2.json")
    }
    "codebuildbasepolicy_talliant_prod_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-prod-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_proctoring_build_us_east_1_6f9ab2.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_dev_egress_pipeline_24dca0.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_qa_tts_pipeline_d7f3f1.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_tts_pipeline_f04435.json")
    }
    "codebuildbasepolicy_talliant_dev_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_dev_interview_ui_build_ap_south_1_b595bc.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_qa_interview_agent_pipeline_ad130f.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_dev_interview_ui_pipeline_e14f6a.json")
    }
    "codebuildbasepolicy_talliant_qa_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_tts_build_ap_south_1_f3bde2.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_prod_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliantwebsite-prod-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_prod_ap_south_1_747901701678_50e2bc.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_dev_interview_ui_pipeline_0e9f5f.json")
    }
    "codebuildbasepolicy_talliant_qa_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_agent_build_ap_south_1_7115f6.json")
    }
    "codebuildbasepolicy_talliant_web_role_dev_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-web-role-dev-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_web_role_dev_ap_south_1_ecaeda.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_webapi_pipeline_88631d.json")
    }
    "codebuildbasepolicy_talliant_qa_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_egress_build_ap_south_1_9eaedf.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_web_prod_pipeline_95a741.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_api_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-Talliantwebsite-api-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliantwebsite_api_ap_south_1_747901701678_565d79.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_us_east_1_talliant_dev_proctoring_pipeline_aa601f.json")
    }
    "codebuildbasepolicy_talliant_job_profile_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-job-profile-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_job_profile_us_east_1_b4cc8d.json")
    }
    "start_pipeline_execution_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "start-pipeline-execution-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/start_pipeline_execution_ap_south_1_talliantweb_dev_pipeline_13c8e1.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_web_dev_pipeline_e7fe5b.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_proctoring_build_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_proctoring_build_us_east_1_747901701678_6d25a1.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_proctoring_build_us_east_1_74790170167" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-prod-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_proctoring_build_us_east_1_74790170167_049c5b.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_admin_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-admin-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_admin_dev_us_east_1_747901701678_92b510.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_qa_interview_ui_pipeline_e16104.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_dev_interview_agent_pipeline_0b4b92.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_qa_tts_pipeline_ecb694.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_web_dev_pipeline_2aa3a1.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_us_east_1_talliant_qa_proctoring_pipeline_31c70e.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_ui_pipeline_022fa8.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_prod_egress_pipeline_518e25.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_772899.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_prod_chatbot_pipeline_72eb29.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_dev_us_east_1_747901701678_05fa42.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliantwb_dev_prod_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliantwb-dev-prod-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliantwb_dev_prod_ap_south_1_747901701678_efa5df.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_interview_ui_build_ap_south_1_7490cb.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_agent_build_ap_south_1_6d03c9.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_prod_interview_agent_pipeline_b0fcd8.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_prod_interview_ui_pipeline_ba5b9c.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_prod_tts_pipeline_a7785b.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_agent_pipeline_8639e3.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_dev_tts_pipeline_d84822.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui_pipeline_1633cc.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_us_east_1_talliant_prod_proctoring_pipeline_7e3104.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipeline_ee6ffc.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_tts_build_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-TTS-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_tts_build_ap_south_1_747901701678_a2ec31.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_dev_us_east_1_747901701678_0a2f9e.json")
    }
    "codebuildbasepolicy_talliant_prod_chatbot_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-prod-chatbot-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_chatbot_ap_south_1_83b3a2.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_tts_pipeline_28e1e3.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_6c3438.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_agent_pipeline_1c5b28.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_prod_tts_pipeline_1be61e.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_interview_agent_pipeline_b28f82.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_interview_ui_build_ap_south_1_8c7a31.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_us_east_1_747901701678_a5569e.json")
    }
    "codebuildbasepolicy_talliant_crons_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-crons-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_crons_us_east_1_387374.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_proctoring_build_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-proctoring-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_proctoring_build_us_east_1_747901701678_2028ad.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_qa_us_east_1_747901701678_880c24.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_livekit_agent0build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-livekit-agent0build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_livekit_agent0build_ap_south_1_9d6f64.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_ui_pipeline_8c809e.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_qa_interview_agent_pipeline_5d8236.json")
    }
    "codebuildbasepolicy_talliant_dev_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_dev_agent_build_ap_south_1_6ced15.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_dev_egress_pipeline_4cea75.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_prod_interview_agent_pipeline_9c3a7b.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_qa_egress_pipeline_bda393.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_interview_ui_build_ap_south_1_b1b67d.json")
    }
    "codebuildbasepolicy_talliant_qa_interview_agent_build_qa_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-interview-agent-build-qa-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_interview_agent_build_qa_ap_south_1_4407fe.json")
    }
    "codepipeline_ecrsource_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECRSource-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecrsource_ap_south_1_talliantweb_dev_pipeline_b3c328.json")
    }
    "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_us_east_1_talliant_qa_proctoring_pipeline_c38738.json")
    }
    "codebuildbasepolicy_talliant_qa_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_proctoring_build_us_east_1_2442d3.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_qa_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-qa-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_qa_us_east_1_747901701678_cf8995.json")
    }
    "codebuildsecretsmanagerpolicy_talliant_automation_qa_us_east_1" = {
      name   = "CodeBuildSecretsManagerPolicy-talliant-automation-qa-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagerpolicy_talliant_automation_qa_us_east_1_5667ed.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline_c1a704.json")
    }
    "codebuildbasepolicy_talliant_automation_qa_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-automation-qa-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_automation_qa_us_east_1_f97285.json")
    }
    "codepipeline_codeconnections_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-CodeConnections-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_us_east_1_talliant_qa_proctoring_pipeline_fa907f.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_05824c.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_chatbot_pipeline_af5893.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_interview_agent_pipeline_ff34d0.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_dev_tts_pipeline_9c84eb.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_qa_interview_ui_pipeline_1fcdb9.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_dev_egress_pipeline_e924a2.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_chatbot_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-prod-chatbot-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_prod_chatbot_ap_south_1_747901701678_248aff.json")
    }
    "codebuildbasepolicy_codebuild_talliant_automation_qa_service_role_new_us_east_1" = {
      name   = "CodeBuildBasePolicy-codebuild-talliant-automation-qa-service-role-new-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_codebuild_talliant_automation_qa_service_role_new_us_east_1_3451d0.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-frontend-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_frontend_us_east_1_747901701678_84674b.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliantweb_dev_pipeline_84e60a.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_prod_interview_agent_pipeline_054cc2.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_livekit_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-livekit-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_livekit_agent_build_ap_south_1_e08078.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui_pipeline_6cb932.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_qa_agent_pipeline_eec3c3.json")
    }
    "codepipeline_ecsdeploywithpassroles_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_us_east_1_talliant_prod_proctoring_pipeline_65f38c.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_33013a.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_agent_build_ap_south_1_e4d5a7.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_tts_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_qa_tts_pipeline_a58d90.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_us_east_1_74790170167" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-interview-ui-build-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_us_east_1_74790170167_946c60.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_webapi_pipeline_fbfd68.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-dev-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_dev_egress_pipeline_91fe12.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_qa_agent_pipeline_5f867a.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_egress_build_ap_south_1_4c89b8.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipeline_75ac18.json")
    }
    "codebuildbasepolicy_talliant_prod_livekit_agent_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-livekit-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_livekit_agent_build_ap_south_1_aef943.json")
    }
    "codepipeline_codebuild_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliantweb_dev_pipeline_f038ff.json")
    }
    "codepipeline_ecsdeploy_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeploy-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_us_east_1_talliant_prod_proctoring_pipeline_4fcd8d.json")
    }
    "talliantlambdarolepolicy" = {
      name   = "talliantlambdarolepolicy"
      path   = "/"
      policy = file("${path.module}/policies/iam/talliantlambdarolepolicy_6a1cc2.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_web_prod_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-web-prod-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_web_prod_pipeline_cf0dd7.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui_pipeline_cc3c19.json")
    }
    "talliant_prod_manual_interview_rolepolicy" = {
      name   = "talliant-PROD-manual-interview-rolePolicy"
      path   = "/"
      policy = file("${path.module}/policies/iam/talliant_prod_manual_interview_rolepolicy_c94a1b.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pipeline_b48c35.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_prod_interview_ui_pipeline_c51dc6.json")
    }
    "codebuildbasepolicy_talliant_screening_dev_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-screening-dev-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_screening_dev_us_east_1_4850bf.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliantweb_dev_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-Talliantweb-dev-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliantweb_dev_ap_south_1_8fce03.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_prod_chatbot_pipeline_3865ae.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_ui_pipeline_0bbbe7.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-prod-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_prod_interview_agent_pipeline_555903.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-prod-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_us_east_1_talliant_prod_proctoring_pipeline_3e2182.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-qa-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1_d9ddda.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1_7479017016" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-qa-interview-ui-build-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_qa_interview_ui_build_ap_south_1_7479017016_8fa11c.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_us_east_1_747901701678_47eb24.json")
    }
    "codebuildbasepolicy_talliantwb_dev_prod_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliantwb-dev-prod-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliantwb_dev_prod_ap_south_1_f3ff7a.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_dev_interview_ui_pipeline_8959b6.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pipeline_e2e379.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_web_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-web-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_web_ap_south_1_014d90.json")
    }
    "codebuildbasepolicy_talliant_dev_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_dev_tts_build_ap_south_1_b7f872.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_webapi_pipeline_b33481.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_web_ap_south_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-dev-web-ap-south-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_dev_web_ap_south_1_747901701678_49018f.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_webapi_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_webapi_pipeline_415b84.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeline_a94446.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_dev_interview_agent_pipeline_233161.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliantweb_dev_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-Talliantweb-dev-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliantweb_dev_pipeline_af8f3c.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_chatbot_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-chatbot-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_prod_chatbot_pipeline_7b6081.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_agent_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-qa-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_qa_interview_agent_pipeline_666196.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_qa_egress_pipeline_576714.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_agent_build_ap_south_1_dba82f.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_dev_interview_agent_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-interview-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_dev_interview_agent_pipeline_c8e784.json")
    }
    "codepipeline_codebuild_ap_south_1_talliantapi_web_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-Talliantapi-web-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliantapi_web_pipeline_205ddb.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_test_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-job-profile-test-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_job_profile_test_us_east_1_747901701678_43bdcd.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_tts_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-dev-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_dev_tts_build_ap_south_1_0428ef.json")
    }
    "codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_egress_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerSourceCredentialsPolicy-talliant-PROD-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagersourcecredentialspolicy_talliant_prod_egress_build_ap_south_1_dea665.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_prod_tts_pipeline_e855ec.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipeline_0ead34.json")
    }
    "codebuildbasepolicy_talliant_prod_interview_ui_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-interview-ui-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_interview_ui_build_ap_south_1_5cc487.json")
    }
    "codebuildbasepolicy_talliant_dev_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_dev_egress_build_ap_south_1_10bf05.json")
    }
    "talliant_app_sync_inline" = {
      name   = "Talliant_App_Sync_inline"
      path   = "/"
      policy = file("${path.module}/policies/iam/talliant_app_sync_inline_212c9c.json")
    }
    "codebuildbasepolicy_talliant_qa_livekit_agent0build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-qa-livekit-agent0build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_qa_livekit_agent0build_ap_south_1_1d7f7e.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_tts_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-PROD-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_tts_pipeline_6df962.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_prod_egress_pipeline_83b76b.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline" = {
      name   = "AWSCodePipelineServiceRole-ap-south-1-Talliant-webapi-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline_a88c28.json")
    }
    "codebuildbasepolicy_talliant_prod_tts_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-TTS-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_tts_build_ap_south_1_78d2eb.json")
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "AWSCodePipelineServiceRole-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/awscodepipelineservicerole_us_east_1_talliant_dev_proctoring_pipeline_e959bd.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_prod_egress_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-prod-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_prod_egress_pipeline_2bcde0.json")
    }
    "codepipeline_ecsdeploy_us_east_1_talliant_qa_proctoring_pipeline" = {
      name   = "CodePipeline-ECSDeploy-us-east-1-talliant-qa-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_us_east_1_talliant_qa_proctoring_pipeline_217da4.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_ui_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-prod-interview-ui-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_prod_interview_ui_pipeline_b31143.json")
    }
    "codepipeline_codeconnections_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-CodeConnections-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codeconnections_ap_south_1_talliant_qa_egress_pipeline_130afb.json")
    }
    "codebuildbasepolicy_talliantwebsite_api_ap_south_1" = {
      name   = "CodeBuildBasePolicy-Talliantwebsite-api-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliantwebsite_api_ap_south_1_3a0f32.json")
    }
    "codebuildbasepolicy_talliant_admin_dev_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-admin-dev-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_admin_dev_us_east_1_96aced.json")
    }
    "codebuildsecretsmanagerpolicy_talliant_qa_interview_agent_build_ap_south_1" = {
      name   = "CodeBuildSecretsManagerPolicy-talliant-qa-interview-agent-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildsecretsmanagerpolicy_talliant_qa_interview_agent_build_ap_south_1_e038bc.json")
    }
    "codepipeline_ecsdeploy_ap_south_1_talliant_dev_tts_pipeline" = {
      name   = "CodePipeline-ECSDeploy-ap-south-1-talliant-dev-TTS-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploy_ap_south_1_talliant_dev_tts_pipeline_0fae02.json")
    }
    "codebuildbasepolicy_talliant_prod_egress_build_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliant-PROD-egress-build-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_prod_egress_build_ap_south_1_6e0ebe.json")
    }
    "codepipeline_codebuild_ap_south_1_talliant_qa_agent_pipeline" = {
      name   = "CodePipeline-CodeBuild-ap-south-1-talliant-qa-agent-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_ap_south_1_talliant_qa_agent_pipeline_b6dd68.json")
    }
    "codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_egress_pipeline" = {
      name   = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-talliant-qa-egress-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_ecsdeploywithpassroles_ap_south_1_talliant_qa_egress_pipeline_1c7879.json")
    }
    "codebuildbasepolicy_talliantwebsite_prod_ap_south_1" = {
      name   = "CodeBuildBasePolicy-talliantwebsite-prod-ap-south-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliantwebsite_prod_ap_south_1_f7b6fc.json")
    }
    "codepipeline_codebuild_us_east_1_talliant_dev_proctoring_pipeline" = {
      name   = "CodePipeline-CodeBuild-us-east-1-talliant-dev-proctoring-pipeline"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codepipeline_codebuild_us_east_1_talliant_dev_proctoring_pipeline_8a7640.json")
    }
    "codebuildbasepolicy_talliant_dev_proctoring_build_us_east_1" = {
      name   = "CodeBuildBasePolicy-talliant-dev-proctoring-build-us-east-1"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildbasepolicy_talliant_dev_proctoring_build_us_east_1_7f5c53.json")
    }
    "codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_dev_us_east_1_747901701678" = {
      name   = "CodeBuildCodeConnectionsSourceCredentialsPolicy-talliant-candidate-dev-us-east-1-747901701678"
      path   = "/service-role/"
      policy = file("${path.module}/policies/iam/codebuildcodeconnectionssourcecredentialspolicy_talliant_candidate_dev_us_east_1_747901701678_18c09c.json")
    }
  }

  iam_role = {
    "awscodepipelineservicerole_ap_south_1_talliant_dev_agent" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-agent"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_dev_agent.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-egress-pipel"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_dev_egress_pipel.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_dev_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-dev-TTS-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-chatbot-pip"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-egress-pipe"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_prod_egress_pipe.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-prod-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_prod_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-PROD-TTS-pipelin"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-egress-pipeli"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_qa_egress_pipeli.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-aget"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-interview-ui"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_ui.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-qa-TTS-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-talliant-web-prod-pipelin"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliant-webapi-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliant_webapi_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliantapi-web-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliantapi_web_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline" = {
      name                 = "AWSCodePipelineServiceRole-ap-south-1-Talliantweb-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_dev_proctoring" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-dev-proctoring"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_us_east_1_talliant_dev_proctoring.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_prod_proctoring" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-prod-proctoring"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_us_east_1_talliant_prod_proctoring.json")
      tags                 = {}
    }
    "awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip" = {
      name                 = "AWSCodePipelineServiceRole-us-east-1-talliant-qa-proctoring-pip"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/awscodepipelineservicerole_us_east_1_talliant_qa_proctoring_pip.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_automation_qa_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_automation_qa_service_role_new" = {
      name                 = "codebuild-talliant-automation-qa-service-role-new"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_automation_qa_service_role_new.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_dev_agent_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_egress_build_service_role" = {
      name                 = "codebuild-talliant-dev-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_dev_egress_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-dev-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_dev_interview_ui_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-dev-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_dev_proctoring_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_dev_tts_build_service_role" = {
      name                 = "codebuild-talliant-dev-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_dev_tts_build_service_role.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_chatbot_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_egress_build_service_role" = {
      name                 = "codebuild-talliant-PROD-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_egress_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-PROD-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_interview_ui_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role" = {
      name                 = "codebuild-talliant-PROD-livekit-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_livekit_agent_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-prod-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_proctoring_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_prod_tts_build_service_role" = {
      name                 = "codebuild-talliant-PROD-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_prod_tts_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_agent_build_service_role" = {
      name                 = "codebuild-talliant-qa-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_agent_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_egress_build_service_role" = {
      name                 = "codebuild-talliant-qa-egress-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_egress_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_agent_build_qa_service_role" = {
      name                 = "codebuild-talliant-qa-interview-agent-build-qa-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_interview_agent_build_qa_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_agent_build_service_role" = {
      name                 = "codebuild-talliant-qa-interview-agent-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_interview_agent_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_interview_ui_build_service_role" = {
      name                 = "codebuild-talliant-qa-interview-ui-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_interview_ui_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_livekit_agent0build_service_role" = {
      name                 = "codebuild-talliant-qa-livekit-agent0build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_livekit_agent0build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_proctoring_build_service_role" = {
      name                 = "codebuild-talliant-qa-proctoring-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_proctoring_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_qa_tts_build_service_role" = {
      name                 = "codebuild-talliant-qa-TTS-build-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_qa_tts_build_service_role.json")
      tags                 = {}
    }
    "codebuild_talliant_screening_dev_service_role" = {
      name                 = "codebuild-talliant-screening-dev-service-role"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/codebuild_talliant_screening_dev_service_role.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/codepipelineservicerole_ap_south_1_talliant_prod_interview_agent.json")
      tags                 = {}
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline" = {
      name                 = "cwe-role-ap-south-1-Talliantweb-dev-pipeline"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/cwe_role_ap_south_1_talliantweb_dev_pipeline.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/switch_talliant_interview_dev_taskdef_role_espft80b.json")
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
      assume_role_policy   = file("${path.module}/policies/trust/talliant_process_resume_upload_by_hr_dev_role_hh6bk805.json")
      tags                 = {}
    }
    "talliant_process_resume_upload_by_hr_prod_role_j9icfn09" = {
      name                 = "Talliant-process-resume-upload-by-hr-prod-role-j9icfn09"
      path                 = "/service-role/"
      max_session_duration = 3600
      assume_role_policy   = file("${path.module}/policies/trust/talliant_process_resume_upload_by_hr_prod_role_j9icfn09.json")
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
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_codeconnections_tts_dev.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_tts_s3_read_list" = {
      name     = "tts-s3-read-list"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_dev_tts_pipeline_tts_s3_read_list.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_talliant_prod_chatbot_policy" = {
      name     = "talliant-prod-chatbot-policy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_prod_chatbot_pip_talliant_prod_chatbot_policy.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codeconnect_prod_tts" = {
      name     = "codeconnect-prod-tts"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_codeconnect_prod_tts.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_tts_prod_s3_read" = {
      name     = "tts-prod-s3-read"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_prod_tts_pipelin_tts_prod_s3_read.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codebuild_access" = {
      name     = "codebuild-access"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codebuild_access.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codestarconnection" = {
      name     = "codestarconnection"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_qa_interview_aget_codestarconnection.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codeconnections_tts_qa" = {
      name     = "CodeConnections-TTS-QA"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_codeconnections_tts_qa.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_tts_qa_policy" = {
      name     = "tts-qa-policy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_qa_tts_pipeline_tts_qa_policy.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_piplinerole" = {
      name     = "piplinerole"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_web_dev_pipeline_piplinerole.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codebuild_pipelinebuild" = {
      name     = "codebuild-pipelinebuild"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codebuild_pipelinebuild.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploy_ap_south_1_ta" = {
      name     = "CodePipeline-ECSDeploy-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploy_ap_south_1_ta.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploywithpassroles_" = {
      name     = "CodePipeline-ECSDeployWithPassRoles-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_codepipeline_ecsdeploywithpassroles_.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_ecr_ecspolicy" = {
      name     = "ecr-ecspolicy"
      role_key = "awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliant_web_prod_pipelin_ecr_ecspolicy.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codebuildtalliant" = {
      name     = "codebuildtalliant"
      role_key = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codebuildtalliant.json")
    }
    "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_codeconnections_ap_south" = {
      name     = "CodePipeline-CodeConnections-ap-south-1-talliant-dev-web"
      role_key = "awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/awscodepipelineservicerole_ap_south_1_talliantweb_dev_pipeline_codepipeline_codeconnections_ap_south.json")
    }
    "codebuild_talliant_admin_dev_service_role_custompolicy" = {
      name     = "custompolicy"
      role_key = "codebuild_talliant_admin_dev_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_admin_dev_service_role_custompolicy.json")
    }
    "codebuild_talliant_admin_dev_service_role_secretaddprofile" = {
      name     = "secretaddprofile"
      role_key = "codebuild_talliant_admin_dev_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_admin_dev_service_role_secretaddprofile.json")
    }
    "codebuild_talliant_dev_egress_build_service_role_talliant_egress_codebuild_ecraccess" = {
      name     = "talliant-egress-codebuild-ECRaccess"
      role_key = "codebuild_talliant_dev_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_dev_egress_build_service_role_talliant_egress_codebuild_ecraccess.json")
    }
    "codebuild_talliant_dev_interview_ui_build_service_role_readdevenvsecrets" = {
      name     = "ReadDevEnvSecrets"
      role_key = "codebuild_talliant_dev_interview_ui_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_dev_interview_ui_build_service_role_readdevenvsecrets.json")
    }
    "codebuild_talliant_dev_tts_build_service_role_talliant_dev_tts_build_srole" = {
      name     = "talliant-dev-tts-build-SRole"
      role_key = "codebuild_talliant_dev_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_dev_tts_build_service_role_talliant_dev_tts_build_srole.json")
    }
    "codebuild_talliant_job_profile_service_role_jobprofilesecretaccess" = {
      name     = "jobprofilesecretaccess"
      role_key = "codebuild_talliant_job_profile_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_job_profile_service_role_jobprofilesecretaccess.json")
    }
    "codebuild_talliant_prod_chatbot_service_role_ecrauthroization" = {
      name     = "ecrauthroization"
      role_key = "codebuild_talliant_prod_chatbot_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_prod_chatbot_service_role_ecrauthroization.json")
    }
    "codebuild_talliant_prod_egress_build_service_role_talliant_egress_codebuild_ecraccess_prod" = {
      name     = "talliant-egress-codebuild-ECRaccess-PROD"
      role_key = "codebuild_talliant_prod_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_prod_egress_build_service_role_talliant_egress_codebuild_ecraccess_prod.json")
    }
    "codebuild_talliant_prod_livekit_agent_build_service_role_cloudwatchlogspolicy" = {
      name     = "CloudWatchLogsPolicy"
      role_key = "codebuild_talliant_prod_livekit_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_prod_livekit_agent_build_service_role_cloudwatchlogspolicy.json")
    }
    "codebuild_talliant_prod_tts_build_service_role_s3_build_tts_prod" = {
      name     = "s3-build-tts-prod"
      role_key = "codebuild_talliant_prod_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_prod_tts_build_service_role_s3_build_tts_prod.json")
    }
    "codebuild_talliant_prod_tts_build_service_role_tts_prod_build" = {
      name     = "tts-prod-build"
      role_key = "codebuild_talliant_prod_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_prod_tts_build_service_role_tts_prod_build.json")
    }
    "codebuild_talliant_qa_agent_build_service_role_codebuildsecretsaccess" = {
      name     = "CodeBuildSecretsAccess"
      role_key = "codebuild_talliant_qa_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_agent_build_service_role_codebuildsecretsaccess.json")
    }
    "codebuild_talliant_qa_egress_build_service_role_talliant_egress_codebuild_ecraccess_qa" = {
      name     = "talliant-egress-codebuild-ECRaccess-QA"
      role_key = "codebuild_talliant_qa_egress_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_egress_build_service_role_talliant_egress_codebuild_ecraccess_qa.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codebuildecrloginfix" = {
      name     = "CodeBuildECRLoginFix"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_interview_agent_build_service_role_codebuildecrloginfix.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_codepipelinepassrole" = {
      name     = "CodePipelinePassRole"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_interview_agent_build_service_role_codepipelinepassrole.json")
    }
    "codebuild_talliant_qa_interview_agent_build_service_role_talliant_qa_secretsmanagerpolicy" = {
      name     = "talliant-qa-secretsmanagerPolicy"
      role_key = "codebuild_talliant_qa_interview_agent_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_interview_agent_build_service_role_talliant_qa_secretsmanagerpolicy.json")
    }
    "codebuild_talliant_qa_interview_ui_build_service_role_talliant_qa_ecr" = {
      name     = "talliant-qa-ecr"
      role_key = "codebuild_talliant_qa_interview_ui_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_interview_ui_build_service_role_talliant_qa_ecr.json")
    }
    "codebuild_talliant_qa_tts_build_service_role_qa_tts" = {
      name     = "qa-tts"
      role_key = "codebuild_talliant_qa_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_tts_build_service_role_qa_tts.json")
    }
    "codebuild_talliant_qa_tts_build_service_role_tts_qa_build" = {
      name     = "tts-qa-build"
      role_key = "codebuild_talliant_qa_tts_build_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliant_qa_tts_build_service_role_tts_qa_build.json")
    }
    "codebuild_talliantwebsite_prod_service_role_codebuild_ecrpermission" = {
      name     = "codebuild-ecrpermission"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliantwebsite_prod_service_role_codebuild_ecrpermission.json")
    }
    "codebuild_talliantwebsite_prod_service_role_start_pipeline_execution_ap_south_1_talliantweb_prod_pip" = {
      name     = "start-pipeline-execution-ap-south-1-Talliantweb-prod-pipeline"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliantwebsite_prod_service_role_start_pipeline_execution_ap_south_1_talliantweb_prod_pip.json")
    }
    "codebuild_talliantwebsite_prod_service_role_talliantwebsite_prodpolicy" = {
      name     = "Talliantwebsite-prodpolicy"
      role_key = "codebuild_talliantwebsite_prod_service_role"
      policy   = file("${path.module}/policies/inline/codebuild_talliantwebsite_prod_service_role_talliantwebsite_prodpolicy.json")
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_awscodepipline_talliantweb_role" = {
      name     = "awscodepipline-talliantweb-role"
      role_key = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/cwe_role_ap_south_1_talliantweb_dev_pipeline_awscodepipline_talliantweb_role.json")
    }
    "cwe_role_ap_south_1_talliantweb_dev_pipeline_codebuild_ecrpermission" = {
      name     = "codebuild-ecrpermission"
      role_key = "cwe_role_ap_south_1_talliantweb_dev_pipeline"
      policy   = file("${path.module}/policies/inline/cwe_role_ap_south_1_talliantweb_dev_pipeline_codebuild_ecrpermission.json")
    }
    "lambda_ecs_kokoro_dev_scaler_role_lambda_ecs_kokoro_dev_scaler_role" = {
      name     = "lambda-ecs-kokoro-dev-scaler-role"
      role_key = "lambda_ecs_kokoro_dev_scaler_role"
      policy   = file("${path.module}/policies/inline/lambda_ecs_kokoro_dev_scaler_role_lambda_ecs_kokoro_dev_scaler_role.json")
    }
    "nopstalliant_nopstalliantread" = {
      name     = "nopstalliantread"
      role_key = "nopstalliant"
      policy   = file("${path.module}/policies/inline/nopstalliant_nopstalliantread.json")
    }
    "switch_talliant_interview_dev_taskdef_role_espft80b_ecs_lambda_taskdef_update_policy" = {
      name     = "ecs-lambda-taskdef-update-policy"
      role_key = "switch_talliant_interview_dev_taskdef_role_espft80b"
      policy   = file("${path.module}/policies/inline/switch_talliant_interview_dev_taskdef_role_espft80b_ecs_lambda_taskdef_update_policy.json")
    }
    "talliant_frimrmplan_schduler_talliant_firmplan_schduler_policy" = {
      name     = "talliant-firmplan-schduler-policy"
      role_key = "talliant_frimrmplan_schduler"
      policy   = file("${path.module}/policies/inline/talliant_frimrmplan_schduler_talliant_firmplan_schduler_policy.json")
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_lamda_ec2" = {
      name     = "LAmda-ec2"
      role_key = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy   = file("${path.module}/policies/inline/talliant_process_resume_upload_by_hr_dev_role_hh6bk805_lamda_ec2.json")
    }
    "talliant_process_resume_upload_by_hr_dev_role_hh6bk805_s3microsoftblob" = {
      name     = "s3microsoftblob"
      role_key = "talliant_process_resume_upload_by_hr_dev_role_hh6bk805"
      policy   = file("${path.module}/policies/inline/talliant_process_resume_upload_by_hr_dev_role_hh6bk805_s3microsoftblob.json")
    }
    "talliant_web_role_dev_codebuild_ecr_access_policy" = {
      name     = "Codebuild-ecr-access-policy"
      role_key = "talliant_web_role_dev"
      policy   = file("${path.module}/policies/inline/talliant_web_role_dev_codebuild_ecr_access_policy.json")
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
      policy_arn = "arn:aws:iam::747901701678:policy/service-role/AWSLambdaBasicExecutionRole-97f9c86c-e5b5-40f0-b732-1bd7eaac379f"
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
      policy_arn = "arn:aws:iam::747901701678:policy/service-role/AWSLambdaBasicExecutionRole-007e271f-e660-4de6-b961-dbd56cf4540c"
    }
    "talliant_process_resume_upload_by_hr_prod_role_j9icfn09_awslambdabasicexecutionrole_09590f18_5010_4f" = {
      role_key   = "talliant_process_resume_upload_by_hr_prod_role_j9icfn09"
      policy_arn = "arn:aws:iam::747901701678:policy/service-role/AWSLambdaBasicExecutionRole-09590f18-5010-4faf-a941-3ba802eb3c8e"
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

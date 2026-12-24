locals {
  service_discovery_http_namespace = {
    "talliant_interview_develop" = {
      name        = "talliant-interview-develop"
      description = "custom namespace for inteview using livekit interview module"
    }
  }

  sns_topic = {
    "kokoro_sns_cloudwatch_dev" = {
      name   = "kokoro-sns-cloudwatch-dev"
      policy = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:GetTopicAttributes\",\"SNS:SetTopicAttributes\",\"SNS:AddPermission\",\"SNS:RemovePermission\",\"SNS:DeleteTopic\",\"SNS:Subscribe\",\"SNS:ListSubscriptionsByTopic\",\"SNS:Publish\"],\"Resource\":\"arn:aws:sns:ap-south-1:747901701678:kokoro-sns-cloudwatch-dev\",\"Condition\":{\"StringEquals\":{\"AWS:SourceOwner\":\"747901701678\"}}}]}"
    }
  }
}

module "dev_integration" {
  source                           = "../../../modules/integration"
  adoption_approved                = var.adoption_approved
  service_discovery_http_namespace = local.service_discovery_http_namespace
  sns_topic                        = local.sns_topic
}

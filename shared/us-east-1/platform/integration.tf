locals {
  sns_topic = {
    "ecs_scaling_alerts_topic" = {
      name           = "ecs-scaling-alerts-topic"
      display_name   = "ecs-alerts-us"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:us-east-1:747901701678:ecs-scaling-alerts-topic\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = {}
    }
    "qa_approval_notification" = {
      name           = "QA-Approval-notification"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:us-east-1:747901701678:QA-Approval-notification\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = {}
    }
    "prod_approval_notification" = {
      name           = "Prod-Approval-notification"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:us-east-1:747901701678:Prod-Approval-notification\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = {}
    }
  }
}

module "shared_integration" {
  source            = "../../../modules/integration"
  adoption_approved = var.adoption_approved
  sns_topic         = local.sns_topic
}

locals {
  sns_topic = {
    "prod_cron_alerts" = {
      name           = "prod-cron-alerts"
      display_name   = "CRON-ALERT"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:ap-south-1:747901701678:prod-cron-alerts\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = { "Environment" = "Production", "Service" = "Cron", "Owner" = "IT-Security" }
    }
    "ecs_scaling_alerts_topic" = {
      name           = "ecs-scaling-alerts-topic"
      display_name   = "ecs-alerts"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:ap-south-1:747901701678:ecs-scaling-alerts-topic\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = {}
    }
    "codepipeline_prod_approval" = {
      name           = "codepipeline-prod-approval"
      policy         = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:ap-south-1:747901701678:codepipeline-prod-approval\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
      tracing_config = "PassThrough"
      tags           = {}
    }
    "talliantweb_ecs_scaling_notifications" = {
      name         = "Talliantweb-ecs-scaling-notifications"
      display_name = "TalliantWebsite"
      policy       = "{\"Version\":\"2008-10-17\",\"Id\":\"__default_policy_ID\",\"Statement\":[{\"Sid\":\"__default_statement_ID\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"*\"},\"Action\":[\"SNS:Publish\",\"SNS:RemovePermission\",\"SNS:SetTopicAttributes\",\"SNS:DeleteTopic\",\"SNS:ListSubscriptionsByTopic\",\"SNS:GetTopicAttributes\",\"SNS:AddPermission\",\"SNS:Subscribe\"],\"Resource\":\"arn:aws:sns:ap-south-1:747901701678:Talliantweb-ecs-scaling-notifications\",\"Condition\":{\"StringEquals\":{\"AWS:SourceAccount\":\"747901701678\"}}}]}"
    }
  }
}

module "shared_integration" {
  source            = "../../../modules/integration"
  adoption_approved = var.adoption_approved
  sns_topic         = local.sns_topic
}

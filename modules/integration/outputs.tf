output "topic_arns" {
  value = { for key, item in aws_sns_topic.this : key => item.arn }
}

output "policy_arns" {
  value = { for key, item in aws_appautoscaling_policy.this : key => item.arn }
}

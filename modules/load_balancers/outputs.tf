output "target_group_arns" {
  value = { for key, item in aws_lb_target_group.this : key => item.arn }
}

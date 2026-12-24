output "security_group_ids" {
  value = { for key, item in aws_security_group.this : key => item.id }
}

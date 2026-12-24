output "function_arns" {
  value = { for key, item in aws_lambda_function.this : key => item.arn }
}

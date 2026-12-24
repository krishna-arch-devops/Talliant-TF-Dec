resource "aws_lambda_function" "this" {
  for_each = toset(nonsensitive(keys(var.lambda_function)))

  function_name    = var.lambda_function[each.key].function_name
  role             = var.lambda_function[each.key].role
  handler          = var.lambda_function[each.key].handler
  runtime          = var.lambda_function[each.key].runtime
  timeout          = var.lambda_function[each.key].timeout
  memory_size      = var.lambda_function[each.key].memory_size
  architectures    = var.lambda_function[each.key].architectures
  package_type     = var.lambda_function[each.key].package_type
  filename         = var.lambda_function[each.key].filename
  source_code_hash = var.lambda_function[each.key].source_code_hash
  dynamic "tracing_config" {
    for_each = var.lambda_function[each.key].tracing_config
    content {
      mode = tracing_config.value.mode
    }
  }
  dynamic "ephemeral_storage" {
    for_each = var.lambda_function[each.key].ephemeral_storage
    content {
      size = ephemeral_storage.value.size
    }
  }
  dynamic "environment" {
    for_each = var.lambda_function[each.key].environment
    content {
      variables = environment.value.variables
    }
  }
  dynamic "logging_config" {
    for_each = var.lambda_function[each.key].logging_config
    content {
      log_format = logging_config.value.log_format
      log_group  = logging_config.value.log_group
    }
  }
  layers = var.lambda_function[each.key].layers
  dynamic "vpc_config" {
    for_each = var.lambda_function[each.key].vpc_config
    content {
      subnet_ids                  = vpc_config.value.subnet_ids
      security_group_ids          = vpc_config.value.security_group_ids
      ipv6_allowed_for_dual_stack = vpc_config.value.ipv6_allowed_for_dual_stack
    }
  }

  lifecycle {
    prevent_destroy = true
    precondition {
      condition     = filebase64sha256(var.lambda_function[each.key].filename) == var.lambda_function[each.key].source_code_hash
      error_message = "The original Lambda package does not match the recorded deployment hash."
    }
  }
}

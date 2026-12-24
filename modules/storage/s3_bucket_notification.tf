resource "aws_s3_bucket_notification" "this" {
  for_each = var.s3_bucket_notification

  bucket = aws_s3_bucket.this[each.value.bucket_key].bucket
  dynamic "lambda_function" {
    for_each = each.value.lambda_function
    content {
      id                  = lambda_function.value.id
      lambda_function_arn = lambda_function.value.lambda_function_arn
      events              = lambda_function.value.events
      filter_prefix       = lambda_function.value.filter_prefix
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

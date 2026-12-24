resource "aws_s3_bucket_cors_configuration" "this" {
  for_each = var.s3_bucket_cors_configuration

  bucket = aws_s3_bucket.this[each.value.bucket_key].bucket
  dynamic "cors_rule" {
    for_each = each.value.cors_rule
    content {
      allowed_headers = cors_rule.value.allowed_headers
      allowed_methods = cors_rule.value.allowed_methods
      allowed_origins = cors_rule.value.allowed_origins
      expose_headers  = cors_rule.value.expose_headers
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

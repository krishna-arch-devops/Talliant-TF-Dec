resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  for_each = var.s3_bucket_server_side_encryption_configuration

  bucket = aws_s3_bucket.this[each.value.bucket_key].bucket
  dynamic "rule" {
    for_each = each.value.rule
    content {
      bucket_key_enabled = rule.value.bucket_key_enabled
      dynamic "apply_server_side_encryption_by_default" {
        for_each = rule.value.apply_server_side_encryption_by_default
        content {
          sse_algorithm = apply_server_side_encryption_by_default.value.sse_algorithm
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

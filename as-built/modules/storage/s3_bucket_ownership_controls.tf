resource "aws_s3_bucket_ownership_controls" "this" {
  for_each = var.s3_bucket_ownership_controls

  bucket = aws_s3_bucket.this[each.value.bucket_key].bucket
  dynamic "rule" {
    for_each = each.value.rule
    content {
      object_ownership = rule.value.object_ownership
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

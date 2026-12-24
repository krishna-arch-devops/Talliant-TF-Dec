resource "aws_s3_bucket_policy" "this" {
  for_each = var.s3_bucket_policy

  bucket = aws_s3_bucket.this[each.value.bucket_key].bucket
  policy = each.value.policy

  lifecycle {
    prevent_destroy = true
  }
}

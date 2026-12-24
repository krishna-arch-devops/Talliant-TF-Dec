resource "aws_s3_bucket_public_access_block" "this" {
  for_each = var.s3_bucket_public_access_block

  bucket                  = aws_s3_bucket.this[each.value.bucket_key].bucket
  block_public_acls       = each.value.block_public_acls
  ignore_public_acls      = each.value.ignore_public_acls
  block_public_policy     = each.value.block_public_policy
  restrict_public_buckets = each.value.restrict_public_buckets

  lifecycle {
    prevent_destroy = true
  }
}

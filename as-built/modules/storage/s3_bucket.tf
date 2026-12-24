resource "aws_s3_bucket" "this" {
  for_each = var.s3_bucket

  bucket        = each.value.bucket
  force_destroy = each.value.force_destroy

  lifecycle {
    prevent_destroy = true
  }
}

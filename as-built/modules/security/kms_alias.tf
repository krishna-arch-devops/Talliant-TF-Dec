resource "aws_kms_alias" "this" {
  for_each = var.kms_alias

  name          = each.value.name
  target_key_id = each.value.target_key_id

  lifecycle {
    prevent_destroy = true
  }
}

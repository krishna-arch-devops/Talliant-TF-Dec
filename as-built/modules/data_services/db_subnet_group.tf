resource "aws_db_subnet_group" "this" {
  for_each = var.db_subnet_group

  name        = each.value.name
  description = each.value.description
  subnet_ids  = each.value.subnet_ids

  lifecycle {
    prevent_destroy = true
  }
}

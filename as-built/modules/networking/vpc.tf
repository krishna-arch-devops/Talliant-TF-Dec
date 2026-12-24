resource "aws_vpc" "this" {
  for_each = var.vpc

  cidr_block       = each.value.cidr_block
  instance_tenancy = each.value.instance_tenancy
  tags             = each.value.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_service_discovery_private_dns_namespace" "this" {
  for_each = var.service_discovery_private_dns_namespace

  name        = each.value.name
  vpc         = each.value.vpc
  description = each.value.description

  lifecycle {
    prevent_destroy = true
  }
}

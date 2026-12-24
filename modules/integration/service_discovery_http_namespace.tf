resource "aws_service_discovery_http_namespace" "this" {
  for_each = var.service_discovery_http_namespace

  name        = each.value.name
  description = each.value.description

  lifecycle {
    prevent_destroy = true
  }
}

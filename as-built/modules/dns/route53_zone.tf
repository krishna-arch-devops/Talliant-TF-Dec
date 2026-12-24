resource "aws_route53_zone" "this" {
  for_each = var.route53_zone

  name          = each.value.name
  force_destroy = each.value.force_destroy

  lifecycle {
    prevent_destroy = true
  }
}

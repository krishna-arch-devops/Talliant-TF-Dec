resource "aws_ecr_repository" "this" {
  for_each = var.repositories

  name                 = each.key
  image_tag_mutability = "MUTABLE"
  force_delete         = false
  tags                 = {}

  encryption_configuration {
    encryption_type = "AES256"
  }

  image_scanning_configuration {
    scan_on_push = each.value
  }

  lifecycle {
    prevent_destroy = true
  }
}

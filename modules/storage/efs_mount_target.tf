resource "aws_efs_mount_target" "this" {
  for_each = var.efs_mount_target

  file_system_id  = aws_efs_file_system.this[each.value.file_system_key].id
  subnet_id       = each.value.subnet_id
  ip_address      = each.value.ip_address
  security_groups = each.value.security_groups

  lifecycle {
    prevent_destroy = true
  }
}

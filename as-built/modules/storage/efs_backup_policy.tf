resource "aws_efs_backup_policy" "this" {
  for_each = var.efs_backup_policy

  file_system_id = aws_efs_file_system.this[each.value.file_system_key].id
  dynamic "backup_policy" {
    for_each = each.value.backup_policy
    content {
      status = backup_policy.value.status
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

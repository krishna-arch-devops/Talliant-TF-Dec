resource "aws_efs_access_point" "this" {
  for_each = var.efs_access_point

  file_system_id = aws_efs_file_system.this[each.value.file_system_key].id
  tags           = each.value.tags
  dynamic "posix_user" {
    for_each = each.value.posix_user
    content {
      gid = posix_user.value.gid
      uid = posix_user.value.uid
    }
  }
  dynamic "root_directory" {
    for_each = each.value.root_directory
    content {
      path = root_directory.value.path
      dynamic "creation_info" {
        for_each = root_directory.value.creation_info
        content {
          owner_gid   = creation_info.value.owner_gid
          owner_uid   = creation_info.value.owner_uid
          permissions = creation_info.value.permissions
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

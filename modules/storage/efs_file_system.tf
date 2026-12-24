resource "aws_efs_file_system" "this" {
  for_each = var.efs_file_system

  creation_token   = each.value.creation_token
  encrypted        = each.value.encrypted
  kms_key_id       = each.value.kms_key_id
  performance_mode = each.value.performance_mode
  throughput_mode  = each.value.throughput_mode
  tags             = each.value.tags
  dynamic "lifecycle_policy" {
    for_each = each.value.lifecycle_policy
    content {
      transition_to_ia      = lifecycle_policy.value.transition_to_ia
      transition_to_archive = lifecycle_policy.value.transition_to_archive
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

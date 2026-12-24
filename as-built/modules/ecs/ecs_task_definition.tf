resource "aws_ecs_task_definition" "this" {
  for_each = toset(nonsensitive(keys(var.ecs_task_definition)))

  family                   = var.ecs_task_definition[each.key].family
  cpu                      = var.ecs_task_definition[each.key].cpu
  memory                   = var.ecs_task_definition[each.key].memory
  network_mode             = var.ecs_task_definition[each.key].network_mode
  execution_role_arn       = var.ecs_task_definition[each.key].execution_role_arn
  task_role_arn            = var.ecs_task_definition[each.key].task_role_arn
  requires_compatibilities = var.ecs_task_definition[each.key].requires_compatibilities
  container_definitions    = var.ecs_task_definition[each.key].container_definitions
  tags                     = var.ecs_task_definition[each.key].tags
  dynamic "runtime_platform" {
    for_each = var.ecs_task_definition[each.key].runtime_platform
    content {
      operating_system_family = runtime_platform.value.operating_system_family
      cpu_architecture        = runtime_platform.value.cpu_architecture
    }
  }
  dynamic "volume" {
    for_each = var.ecs_task_definition[each.key].volume
    content {
      name = volume.value.name
      dynamic "efs_volume_configuration" {
        for_each = volume.value.efs_volume_configuration
        content {
          file_system_id     = efs_volume_configuration.value.file_system_id
          root_directory     = efs_volume_configuration.value.root_directory
          transit_encryption = efs_volume_configuration.value.transit_encryption
          dynamic "authorization_config" {
            for_each = efs_volume_configuration.value.authorization_config
            content {
              access_point_id = authorization_config.value.access_point_id
              iam             = authorization_config.value.iam
            }
          }
          transit_encryption_port = efs_volume_configuration.value.transit_encryption_port
        }
      }
    }
  }
  dynamic "ephemeral_storage" {
    for_each = var.ecs_task_definition[each.key].ephemeral_storage
    content {
      size_in_gib = ephemeral_storage.value.size_in_gib
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

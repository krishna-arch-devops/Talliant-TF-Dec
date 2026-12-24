locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))

  ecs_task_definition = {
    "talliant_calling_task_55" = {
      family                   = "talliant-calling-task"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-calling-task:55"]
      expected_containers      = local.expected_containers["talliant-calling-task:55"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_candidate_portal_task_48" = {
      family                   = "talliant-candidate-portal-task"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-candidate-portal-task:48"]
      expected_containers      = local.expected_containers["talliant-candidate-portal-task:48"]
      tags                     = {}
    }
    "talliant_crons_task_60" = {
      family                   = "talliant-crons-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-crons-task:60"]
      expected_containers      = local.expected_containers["talliant-crons-task:60"]
      tags                     = {}
    }
    "talliant_email_task_50" = {
      family                   = "talliant-email-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-email-task:50"]
      expected_containers      = local.expected_containers["talliant-email-task:50"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_profile_task_136" = {
      family                   = "talliant-profile-task"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-profile-task:136"]
      expected_containers      = local.expected_containers["talliant-profile-task:136"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
      volume = [
        {
          name = "s3-files-volume-config-fs-033f8b63708bd41be"
        },
      ]
    }
  }
}

module "shared_ecs" {
  source              = "../../../modules/ecs"
  adoption_approved   = var.adoption_approved
  ecs_task_definition = local.ecs_task_definition
}

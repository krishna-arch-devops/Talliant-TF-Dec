locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))

  ecs_cluster = {
    "talliantdev_ecs_cluster" = {
      name = "talliantdev-ecs-cluster"
      tags = {}
      setting = [
        {
          name  = "containerInsights"
          value = "disabled"
        },
      ]
    }
  }

  ecs_cluster_capacity_providers = {
    "talliantdev_ecs_cluster" = {
      cluster_key        = "talliantdev_ecs_cluster"
      capacity_providers = ["FARGATE", "FARGATE_SPOT"]
    }
  }

  ecs_service = {
    "redis_task_develop" = {
      name                               = "redis-task-develop"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/redis-task:5"
      desired_count                      = 1
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = [module.dev_security_groups.security_group_ids["redis_dev_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-a5635oaeje2ultmg"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/redis-task-develop", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "redis-6379-tcp"
              discovery_name = "redis"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "dev.redis.local"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_calling_service" = {
      name                               = "talliant-calling-service"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-calling-task-dev:229"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["calling_tg_dev"]
          container_name   = "talliant-calling-cont"
          container_port   = 8003
        },
      ]
    }
    "talliant_candidate_portal_task_dev_service" = {
      name                               = "talliant-candidate-portal-task-dev-service"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-candidate-portal-task-dev:123"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["candidate_tg_dev"]
          container_name   = "talliant-candidate-portal"
          container_port   = 4173
        },
      ]
    }
    "talliant_crons_task_service" = {
      name                               = "talliant-crons-task-service"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-crons-task-dev:235"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = true
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = ["sg-07e2354f9429c4b3e"]
          assign_public_ip = true
        },
      ]
    }
    "talliant_dev_proctoring_service" = {
      name                               = "talliant-dev-proctoring-service"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-dev-proctoring:20"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = [module.dev_security_groups.security_group_ids["talliant_dev_proctoring_ecs_sg"]]
          assign_public_ip = true
        },
      ]
    }
    "talliant_email_service" = {
      name                               = "talliant-email-service"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-email-task-dev:228"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["email_tg_dev"]
          container_name   = "talliant-email-cont"
          container_port   = 8004
        },
      ]
    }
    "talliant_hr_dev_task" = {
      name                               = "talliant-hr-dev-task"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-hr-dev-task:430"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0a499b00d51676134", "subnet-0b7b2edb98ed6b264"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["dev_hr_frontend"]
          container_name   = "talliant-hr-dev-cont"
          container_port   = 8007
        },
      ]
    }
    "talliant_profile_service_develop" = {
      name                               = "talliant-profile-service-develop"
      cluster_key                        = "talliantdev_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-profile-task-dev:675"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = true
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      capacity_provider_strategy = [
        {
          capacity_provider = "FARGATE"
          base              = 0
          weight            = 1
        },
      ]
      deployment_circuit_breaker = [
        {
          enable   = true
          rollback = true
        },
      ]
      deployment_controller = [
        {
          type = "ECS"
        },
      ]
      network_configuration = [
        {
          subnets          = ["subnet-0db9df75a652acf49", "subnet-00bcad53e0af8aa91"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["dev_profile_tg"]
          container_name   = "talliant-profile-cont"
          container_port   = 8001
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-a5635oaeje2ultmg"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-profile-service-develop", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliant_calling_task_dev_229" = {
      family                   = "talliant-calling-task-dev"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-calling-task-dev:229"]
      expected_containers      = local.expected_containers["talliant-calling-task-dev:229"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_candidate_portal_task_dev_123" = {
      family                   = "talliant-candidate-portal-task-dev"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-candidate-portal-task-dev:123"]
      expected_containers      = local.expected_containers["talliant-candidate-portal-task-dev:123"]
      tags                     = {}
    }
    "talliant_crons_task_dev_235" = {
      family                   = "talliant-crons-task-dev"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-crons-task-dev:235"]
      expected_containers      = local.expected_containers["talliant-crons-task-dev:235"]
      tags                     = {}
    }
    "talliant_dev_proctoring_20" = {
      family                   = "talliant-dev-proctoring"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-dev-proctoring:20"]
      expected_containers      = local.expected_containers["talliant-dev-proctoring:20"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_email_task_dev_228" = {
      family                   = "talliant-email-task-dev"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-email-task-dev:228"]
      expected_containers      = local.expected_containers["talliant-email-task-dev:228"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_hr_dev_task_430" = {
      family                   = "talliant-hr-dev-task"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-hr-dev-task:430"]
      expected_containers      = local.expected_containers["talliant-hr-dev-task:430"]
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
    "talliant_profile_task_dev_675" = {
      family                   = "talliant-profile-task-dev"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-profile-task-dev:675"]
      expected_containers      = local.expected_containers["talliant-profile-task-dev:675"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
      volume = [
        {
          name = "s3-files-volume-config-fs-03c269a0701403c8c"
        },
      ]
    }
    "redis_task_5" = {
      family                   = "redis-task"
      cpu                      = "256"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["redis-task:5"]
      expected_containers      = local.expected_containers["redis-task:5"]
    }
  }
}

module "dev_ecs" {
  source                         = "../../../modules/ecs"
  adoption_approved              = var.adoption_approved
  ecs_cluster                    = local.ecs_cluster
  ecs_cluster_capacity_providers = local.ecs_cluster_capacity_providers
  ecs_service                    = local.ecs_service
  ecs_task_definition            = local.ecs_task_definition
}

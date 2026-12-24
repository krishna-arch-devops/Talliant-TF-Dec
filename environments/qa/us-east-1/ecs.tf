locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))

  ecs_cluster = {
    "talliantqa_ecs_cluster" = {
      name = "talliantqa-ecs-cluster"
      tags = { "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform", "Name" = "talliantqa-ecs-cluster" }
      setting = [
        {
          name  = "containerInsights"
          value = "disabled"
        },
      ]
    }
  }

  ecs_service = {
    "talliant_calling_service_617defe4" = {
      name                               = "talliant-calling-service"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-calling-task:55"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = false
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      deployment_circuit_breaker = [
        {
          enable   = false
          rollback = false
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
          target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-calling-tg/f455ecd36cf512aa"
          container_name   = "talliant-calling-cont"
          container_port   = 8003
        },
      ]
    }
    "talliant_candidate_portal_service" = {
      name                               = "talliant-candidate-portal-service"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-candidate-portal-task:48"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = false
      propagate_tags                     = "NONE"
      enable_execute_command             = false
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      deployment_circuit_breaker = [
        {
          enable   = false
          rollback = false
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
          target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-candidate-tg/1b0371f0addb1721"
          container_name   = "talliant-candidate-portal"
          container_port   = 4173
        },
      ]
    }
    "talliant_crons_task_service_w2vzlgt9" = {
      name                               = "talliant-crons-task-service-w2vzlgt9"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-crons-task:60"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 1
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = true
      availability_zone_rebalancing      = "DISABLED"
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
          subnets          = ["subnet-04f86817a8d0af83b", "subnet-0bb5ac1fd8200c93b", "subnet-04986837b3e78b7a8", "subnet-05460a26feb0f0919", "subnet-090573e38bc52772a", "subnet-0baf9963fc3d72017"]
          security_groups  = ["sg-0913409aebe34dca6"]
          assign_public_ip = true
        },
      ]
    }
    "talliant_email_service_e0d492a6" = {
      name                               = "talliant-email-service"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-email-task:50"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = false
      propagate_tags                     = "NONE"
      enable_execute_command             = true
      availability_zone_rebalancing      = "DISABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      deployment_circuit_breaker = [
        {
          enable   = false
          rollback = false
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
          target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-email-tg/db0496cbeba088eb"
          container_name   = "talliant-email-cont"
          container_port   = 8004
        },
      ]
    }
    "talliant_hr_qa_task_service" = {
      name                               = "talliant-hr-QA-task-service"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-hr-QA-task:86"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = true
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
          subnets          = ["subnet-0a499b00d51676134", "subnet-0b7b2edb98ed6b264"]
          security_groups  = ["sg-044b5ece4909d7921"]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.qa_load_balancers.target_group_arns["talliant_hr_qa_tg1_child"]
          container_name   = "talliant-hr-QA-cont"
          container_port   = 8007
        },
      ]
    }
    "talliant_profile_v2" = {
      name                               = "talliant-profile-v2"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-profile-task:136"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = false
      propagate_tags                     = "NONE"
      enable_execute_command             = true
      availability_zone_rebalancing      = "ENABLED"
      deployment_minimum_healthy_percent = 100
      deployment_maximum_percent         = 200
      deployment_circuit_breaker = [
        {
          enable   = false
          rollback = false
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
          target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:${local.aws_account_id}:targetgroup/talliant-profile-tg/947847dda1ee0f95"
          container_name   = "talliant-profile-cont"
          container_port   = 8001
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-ubeh4mombzcxwbmy"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-profile-v2", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_qa_proctoring_service" = {
      name                               = "talliant-qa-proctoring-service"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-qa-proctoring:14"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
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
          security_groups  = [module.qa_security_groups.security_group_ids["talliant_qa_proctoring_ecs_sg"]]
          assign_public_ip = true
        },
      ]
    }
    "talliant_qa_redis_service_new" = {
      name                               = "talliant-qa-redis-service-new"
      cluster_key                        = "talliantqa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-qa-redis:4"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
      scheduling_strategy                = "REPLICA"
      enable_ecs_managed_tags            = true
      propagate_tags                     = "NONE"
      enable_execute_command             = true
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
          security_groups  = ["sg-07e2354f9429c4b3e"]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-ubeh4mombzcxwbmy"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-qa-redis-service-new", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "redis"
              discovery_name = "qaredis"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "qa.redis.local"
                },
              ]
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliant_hr_qa_task_86" = {
      family                   = "talliant-hr-QA-task"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-hr-QA-task:86"]
      expected_containers      = local.expected_containers["talliant-hr-QA-task:86"]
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
    "talliant_qa_proctoring_14" = {
      family                   = "talliant-qa-proctoring"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-qa-proctoring:14"]
      expected_containers      = local.expected_containers["talliant-qa-proctoring:14"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_qa_redis_4" = {
      family                   = "talliant-qa-redis"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = file("${path.module}/containers/talliant_qa_redis_4.json")
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
  }
}

module "qa_ecs" {
  source              = "../../../modules/ecs"
  adoption_approved   = var.adoption_approved
  ecs_cluster         = local.ecs_cluster
  ecs_service         = local.ecs_service
  ecs_task_definition = local.ecs_task_definition
}

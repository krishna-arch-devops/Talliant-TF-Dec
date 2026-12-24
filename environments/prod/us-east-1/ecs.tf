locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))
  ecs_environment_names = {
    "talliant-interview-task-prod:38" = ["AWS_REGION"]
  }

  ecs_cluster = {
    "talliantprod_ecs_cluster" = {
      name = "talliantprod-ecs-cluster"
      tags = { "Environment" = "Prod", "Name" = "talliantprod-ecs-cluster" }
      setting = [
        {
          name  = "containerInsights"
          value = "disabled"
        },
      ]
    }
  }

  ecs_service = {
    "talliant_prod_proctoring_service" = {
      name                               = "talliant-PROD-proctoring-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-PROD-proctoring:8"
      desired_count                      = 1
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_proctoring_ecs_sg"]]
          assign_public_ip = true
        },
      ]
    }
    "talliant_prod_redis_service" = {
      name                               = "talliant-PROD-redis-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-PROD-redis:2"
      desired_count                      = 1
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
      tags                               = { "env" = "prod", "service" = "redis" }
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_redis_prod_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-q4gf424ci2zqewhq"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-PROD-redis-service", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "redis"
              discovery_name = "redisprod"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "prod.redis.local"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_calling_task_prod_service" = {
      name                               = "talliant-calling-task-prod-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-calling-task-prod:54"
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_calling_prod_tg"]
          container_name   = "talliant-calling-cont"
          container_port   = 8003
        },
      ]
    }
    "talliant_candidate_portal_task_prod_service" = {
      name                               = "talliant-candidate-portal-task-prod-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-candidate-portal-task-prod:26"
      desired_count                      = 1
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_public_0"], module.prod_networking.subnet_ids["talliantprod_public_1"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_candidate_prod_tg"]
          container_name   = "talliant-candidate-portal"
          container_port   = 4173
        },
      ]
    }
    "talliant_crons_task_prod_service" = {
      name                               = "talliant-crons-task-prod-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-crons-task-prod:51"
      desired_count                      = 1
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.pinned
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_ecs_sg"]]
          assign_public_ip = true
        },
      ]
    }
    "talliant_email_task_prod_service_3xfccczb" = {
      name                               = "talliant-email-task-prod-service-3xfccczb"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-email-task-prod:58"
      desired_count                      = 1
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_email_prod_tg"]
          container_name   = "talliant-email-cont"
          container_port   = 8004
        },
      ]
    }
    "talliant_frontend_prod_service" = {
      name                               = "talliant-frontend-prod-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-hr-task-prod:36"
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_public_0"], module.prod_networking.subnet_ids["talliantprod_public_1"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_hr_prod_tg"]
          container_name   = "talliant-hr-cont"
          container_port   = 8007
        },
      ]
    }
    "talliant_interview_task_prod" = {
      name                               = "talliant-interview-task-prod"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-interview-task-prod:38"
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_interview_prod_tg"]
          container_name   = "talliant-interview-cont"
          container_port   = 8005
        },
      ]
    }
    "talliant_profile_task_prod_service" = {
      name                               = "talliant-profile-task-prod-service"
      cluster_key                        = "talliantprod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:us-east-1:${local.aws_account_id}:task-definition/talliant-profile-task-prod:90"
      desired_count                      = 1
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.pinned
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
          subnets          = [module.prod_networking.subnet_ids["talliantprod_private_1"], module.prod_networking.subnet_ids["talliantprod_private_0"]]
          security_groups  = [module.prod_security_groups.security_group_ids["talliantprod_alb_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_profile_prod_tg"]
          container_name   = "talliant-profile-cont"
          container_port   = 8001
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:us-east-1:${local.aws_account_id}:namespace/ns-q4gf424ci2zqewhq"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-profile-task-prod-service", "awslogs-create-group" = "true", "awslogs-region" = "us-east-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliant_prod_proctoring_8" = {
      family                   = "talliant-PROD-proctoring"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-PROD-proctoring:8"]
      expected_containers      = local.expected_containers["talliant-PROD-proctoring:8"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_prod_redis_2" = {
      family                   = "talliant-PROD-redis"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = file("${path.module}/containers/talliant_prod_redis_2.json")
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_calling_task_prod_54" = {
      family                   = "talliant-calling-task-prod"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-calling-task-prod:54"]
      expected_containers      = local.expected_containers["talliant-calling-task-prod:54"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_candidate_portal_task_prod_26" = {
      family                   = "talliant-candidate-portal-task-prod"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-candidate-portal-task-prod:26"]
      expected_containers      = local.expected_containers["talliant-candidate-portal-task-prod:26"]
      tags                     = {}
    }
    "talliant_crons_task_prod_51" = {
      family                   = "talliant-crons-task-prod"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-crons-task-prod:51"]
      expected_containers      = local.expected_containers["talliant-crons-task-prod:51"]
      tags                     = {}
    }
    "talliant_email_task_prod_58" = {
      family                   = "talliant-email-task-prod"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-email-task-prod:58"]
      expected_containers      = local.expected_containers["talliant-email-task-prod:58"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_hr_task_prod_36" = {
      family                   = "talliant-hr-task-prod"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-hr-task-prod:36"]
      expected_containers      = local.expected_containers["talliant-hr-task-prod:36"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_interview_task_prod_38" = {
      family                   = "talliant-interview-task-prod"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_interview_task_prod_38.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-interview-task-prod:38"] : {
          name  = name
          value = var.ecs_environment["talliant-interview-task-prod:38"][name]
        }]
      })])
      tags = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
    }
    "talliant_profile_task_prod_90" = {
      family                   = "talliant-profile-task-prod"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/talliantqa-ecs-task-exec-role"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-profile-task-prod:90"]
      expected_containers      = local.expected_containers["talliant-profile-task-prod:90"]
      tags                     = {}
      ephemeral_storage = [
        {
          size_in_gib = 22
        },
      ]
      volume = [
        {
          name = "s3-files-volume-config-fs-0c15c744ac51e70d1"
        },
      ]
    }
  }
}

module "prod_ecs" {
  source              = "../../../modules/ecs"
  adoption_approved   = var.adoption_approved
  ecs_cluster         = local.ecs_cluster
  ecs_service         = local.ecs_service
  ecs_task_definition = local.ecs_task_definition
}

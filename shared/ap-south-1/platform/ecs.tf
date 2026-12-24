locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))

  ecs_cluster = {
    "talliantweb_cluster" = {
      name = "Talliantweb-cluster"
      tags = {}
      setting = [
        {
          name  = "containerInsights"
          value = "enhanced"
        },
      ]
    }
  }

  ecs_cluster_capacity_providers = {
    "talliantweb_cluster" = {
      cluster_key        = "talliantweb_cluster"
      capacity_providers = ["FARGATE", "FARGATE_SPOT"]
    }
  }

  ecs_service = {
    "talliantweb_api_task_service" = {
      name                               = "Talliantweb-api-task-service"
      cluster_key                        = "talliantweb_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/Talliantweb-api-task:1"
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = ["sg-020a324ae2892eb9a"]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.shared_load_balancers.target_group_arns["talliantweb_api_port_tg"]
          container_name   = "Main"
          container_port   = 8000
        },
      ]
    }
    "redis_chatbot_task_service" = {
      name                               = "redis-chatbot-task-service"
      cluster_key                        = "talliantweb_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/redis-chatbot-task:4"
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.shared_security_groups.security_group_ids["redis_chatbot_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-zfyiypa6bvkabh6i"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/redis-chatbot-task-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "redis-chatbot"
              discovery_name = "redis-chatbot-prod"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "redis-chatbot-prod"
                },
              ]
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliantweb_api_task_1" = {
      family                   = "Talliantweb-api-task"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["Talliantweb-api-task:1"]
      expected_containers      = local.expected_containers["Talliantweb-api-task:1"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "redis_chatbot_task_4" = {
      family                   = "redis-chatbot-task"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["redis-chatbot-task:4"]
      expected_containers      = local.expected_containers["redis-chatbot-task:4"]
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
  }
}

module "shared_ecs" {
  source                         = "../../../modules/ecs"
  adoption_approved              = var.adoption_approved
  ecs_cluster                    = local.ecs_cluster
  ecs_cluster_capacity_providers = local.ecs_cluster_capacity_providers
  ecs_service                    = local.ecs_service
  ecs_task_definition            = local.ecs_task_definition
}

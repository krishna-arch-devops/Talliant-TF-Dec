locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))
  ecs_environment_names = {
    "talliant-PROD-interview-recorder-egress-task:18" = ["API_SECRET", "EGRESS_CONFIG_FILE", "API_KEY", "REDIS_ADDRESS", "CPU_CORES", "WS_URL"]
    "talliant-PROD-interview-ui-task:17"              = ["VITE_SHARABLE_LINK", "VITE_API_BASE_URL", "VITE_TOKEN_SERVER_URL", "VITE_API_KEY", "VITE_SESSION_TIMEOUT_MINUTES"]
    "talliant-PROD-livekit-server-task:6"             = ["LIVEKIT_KEYS", "LIVEKIT_REDIS_ADDRESS", "LIVEKIT_LOG_LEVEL"]
    "talliant-kokoro-tts-prod:10"                     = ["KOKORO_VOICE"]
  }

  ecs_cluster = {
    "talliant_prod_ecs_cluster" = {
      name = "talliant-PROD-ecs-cluster"
      tags = { "env" = "prod" }
      setting = [
        {
          name  = "containerInsights"
          value = "enhanced"
        },
      ]
    }
  }

  ecs_cluster_capacity_providers = {
    "talliant_prod_ecs_cluster" = {
      cluster_key        = "talliant_prod_ecs_cluster"
      capacity_providers = ["FARGATE", "FARGATE_SPOT"]
    }
  }

  ecs_service = {
    "talliantweb_prod_task_service" = {
      name                               = "Talliantweb-Prod-task-service"
      cluster                            = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:cluster/Talliantweb-cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/Talliantweb-Prod-task:17"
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliantweb_prod_tg"]
          container_name   = "Main"
          container_port   = 3000
        },
      ]
    }
    "talliant_prod_chatbot_service" = {
      name                               = "talliant-prod-chatbot-service"
      cluster                            = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:cluster/Talliantweb-cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-prod-chatbot:16"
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_chatbot_ecs_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_prod_chatbot_tg"]
          container_name   = "talliant-prod-chatbot-container"
          container_port   = 8000
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-zfyiypa6bvkabh6i"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-prod-chatbot-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_prod_interview_recorder_egress_task_service" = {
      name                               = "talliant-PROD-interview-recorder-egress-task-service"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-PROD-interview-recorder-egress-task:18"
      desired_count                      = 2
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_egress_recorder_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-gizxkpdkea5r2uk5"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-prod-interview-recorder-egress-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_prod_interview_ui_task_service_sb1mfcxd" = {
      name                               = "talliant-PROD-interview-ui-task-service-sb1mfcxd"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-PROD-interview-ui-task:17"
      desired_count                      = 1
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 15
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_ui_alb_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_prod_ui_alb"]
          container_name   = "interview-ui"
          container_port   = 80
        },
      ]
    }
    "talliant_prod_livekit_agent_task_service" = {
      name                               = "talliant-PROD-livekit-agent-task-service"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-PROD-livekit-agent-task:53"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.current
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
          subnets          = ["subnet-09d2df39696e55937"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_agent_sg"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-gizxkpdkea5r2uk5"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-PROD-livekit-agent-task-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_prod_livekit_server_task_service" = {
      name                               = "talliant-PROD-livekit-server-task-service"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-PROD-livekit-server-task:6"
      desired_count                      = 1
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 500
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
          subnets          = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
          security_groups  = [module.prod_security_groups.security_group_ids["talliant_prod_livekit_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_prod_livekit_nlb_7880"]
          container_name   = "livekit-server-PROD"
          container_port   = 7880
        },
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_prod_livekit_nlb_7881"]
          container_name   = "livekit-server-PROD"
          container_port   = 7881
        },
        {
          target_group_arn = module.prod_load_balancers.target_group_arns["talliant_prod_nlb_50000_udp"]
          container_name   = "livekit-server-PROD"
          container_port   = 50000
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-gizxkpdkea5r2uk5"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-PROD-livekit-server-task-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "livekit-server-7880-tcp-prod"
              discovery_name = "7880"
              client_alias = [
                {
                  port     = 7880
                  dns_name = "livekit-7880"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_redis_service" = {
      name                               = "talliant-PROD-redis-service"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-PROD-redis:7"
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
          security_groups  = ["sg-03eed5f3527cef679", module.prod_security_groups.security_group_ids["talliant_prod_redis_sg"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-gizxkpdkea5r2uk5"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-PROD-redis-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "redis"
              discovery_name = "redis"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "redis"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_kokoro_tts_prod_service" = {
      name                               = "talliant-kokoro-tts-prod-service"
      cluster_key                        = "talliant_prod_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-kokoro-tts-prod:10"
      desired_count                      = 2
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = ["sg-02b1205a120d25ed5"]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-gizxkpdkea5r2uk5"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-kokoro-tts-prod-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "8005"
              discovery_name = "kokoro"
              client_alias = [
                {
                  port     = 8005
                  dns_name = "kokoro.talliant-interview-prod"
                },
              ]
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliantweb_prod_task_17" = {
      family                   = "Talliantweb-Prod-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["Talliantweb-Prod-task:17"]
      expected_containers      = local.expected_containers["Talliantweb-Prod-task:17"]
      tags                     = { "Talliantprod" = "prod" }
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_prod_interview_recorder_egress_task_18" = {
      family                   = "talliant-PROD-interview-recorder-egress-task"
      cpu                      = "8192"
      memory                   = "16384"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole-egress-recorder"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole-egress-recorder"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_prod_interview_recorder_egress_task_18.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-PROD-interview-recorder-egress-task:18"] : {
          name  = name
          value = var.ecs_environment["talliant-PROD-interview-recorder-egress-task:18"][name]
        }]
      })])
      tags = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "ARM64"
        },
      ]
    }
    "talliant_prod_interview_ui_task_17" = {
      family                   = "talliant-PROD-interview-ui-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_prod_interview_ui_task_17.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-PROD-interview-ui-task:17"] : {
          name  = name
          value = var.ecs_environment["talliant-PROD-interview-ui-task:17"][name]
        }]
      })])
      tags = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_prod_livekit_agent_task_53" = {
      family                   = "talliant-PROD-livekit-agent-task"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-PROD-livekit-agent-task:53"]
      expected_containers      = local.expected_containers["talliant-PROD-livekit-agent-task:53"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "ARM64"
        },
      ]
    }
    "talliant_prod_livekit_server_task_6" = {
      family                   = "talliant-PROD-livekit-server-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_prod_livekit_server_task_6.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-PROD-livekit-server-task:6"] : {
          name  = name
          value = var.ecs_environment["talliant-PROD-livekit-server-task:6"][name]
        }]
      })])
      tags = { "env" = "prod" }
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_prod_redis_7" = {
      family                   = "talliant-PROD-redis"
      cpu                      = "512"
      memory                   = "1024"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = file("${path.module}/containers/talliant_prod_redis_7.json")
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_kokoro_tts_prod_10" = {
      family                   = "talliant-kokoro-tts-prod"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_kokoro_tts_prod_10.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-kokoro-tts-prod:10"] : {
          name  = name
          value = var.ecs_environment["talliant-kokoro-tts-prod:10"][name]
        }]
      })])
      tags = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "ARM64"
        },
      ]
      volume = [
        {
          name = "models-efs"
          efs_volume_configuration = [
            {
              file_system_id     = "fs-0c555640bfb9a6aa5"
              root_directory     = "/"
              transit_encryption = "ENABLED"
              authorization_config = [
                {
                  access_point_id = "fsap-0ac1c9a1670bc7848"
                  iam             = "ENABLED"
                },
              ]
            },
          ]
        },
        {
          name = "supertonic-models-efs"
          efs_volume_configuration = [
            {
              file_system_id     = "fs-0c555640bfb9a6aa5"
              root_directory     = "/"
              transit_encryption = "ENABLED"
              authorization_config = [
                {
                  access_point_id = "fsap-0f6e928c33ba7532e"
                  iam             = "DISABLED"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_prod_chatbot_16" = {
      family                   = "talliant-prod-chatbot"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-prod-chatbot:16"]
      expected_containers      = local.expected_containers["talliant-prod-chatbot:16"]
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

module "prod_ecs" {
  source                         = "../../../modules/ecs"
  adoption_approved              = var.adoption_approved
  ecs_cluster                    = local.ecs_cluster
  ecs_cluster_capacity_providers = local.ecs_cluster_capacity_providers
  ecs_service                    = local.ecs_service
  ecs_task_definition            = local.ecs_task_definition
}

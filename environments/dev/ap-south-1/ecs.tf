locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))
  ecs_environment_names = {
    "livekit-server-develop:20" = ["LIVEKIT_REDIS_ADDRESS"]
  }

  ecs_cluster = {
    "livekit_interview_develop" = {
      name = "livekit-interview-develop"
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
    "livekit_interview_develop" = {
      cluster_key        = "livekit_interview_develop"
      capacity_providers = ["FARGATE", "FARGATE_SPOT"]
    }
  }

  ecs_service = {
    "talliantweb_dev_task_service" = {
      name                               = "Talliantweb-dev-task-service"
      cluster                            = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:cluster/Talliantweb-cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/Talliantweb-dev-task:48"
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
          security_groups  = [module.dev_security_groups.security_group_ids["talliantweb_dev_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = "arn:aws:elasticloadbalancing:ap-south-1:${local.aws_account_id}:targetgroup/Talliant-web-nextjs-tg/625f181c4dab3425"
          container_name   = "Main"
          container_port   = 3000
        },
      ]
    }
    "livekit_agent_develop_service" = {
      name                               = "livekit-agent-develop-service"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/livekit-agent-develop:230"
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
          subnets          = ["subnet-09d2df39696e55937"]
          security_groups  = [module.dev_security_groups.security_group_ids["talliant_develop_livekit_agent_security_group"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-c5sijxwtlkxfxs5l"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/livekit-agent-develop-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "livekit_server_develop_service" = {
      name                               = "livekit-server-develop-service-"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/livekit-server-develop:20"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 500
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
          subnets          = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
          security_groups  = [module.dev_security_groups.security_group_ids["talliant_develop_livekit_interview_ecs_security_group"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["develop_livekit_interview_7880"]
          container_name   = "livekit-server-dev"
          container_port   = 7880
        },
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["develop_livekit_interview_7881"]
          container_name   = "livekit-server-dev"
          container_port   = 7881
        },
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["develop_livekit_interview_udp"]
          container_name   = "livekit-server-dev"
          container_port   = 50000
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-c5sijxwtlkxfxs5l"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/livekit-server-develop-service-", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "7880"
              discovery_name = "7880"
              client_alias = [
                {
                  port     = 7880
                  dns_name = "livekit-7880"
                },
              ]
            },
            {
              port_name      = "7881"
              discovery_name = "7881"
              client_alias = [
                {
                  port     = 7881
                  dns_name = "livekit-7881"
                },
              ]
            },
          ]
        },
      ]
    }
    "livekitui_develop_service" = {
      name                               = "livekitui-develop-service"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/livekit-ui-develop:54"
      desired_count                      = 1
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 15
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.dev_security_groups.security_group_ids["livekit_ui_develop_sg"]]
          assign_public_ip = false
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["livekit_ui_develop_tg"]
          container_name   = "livekit-ui-develop"
          container_port   = 80
        },
      ]
    }
    "talliant_interview_recorder_egress_develop_service" = {
      name                               = "talliant-interview-recorder-egress-develop-service"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-interview-recorder-egress-develop:52"
      desired_count                      = 2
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
          subnets          = ["subnet-00c7499357434f3b0", "subnet-018980cfb3d13b5b4"]
          security_groups  = [module.dev_security_groups.security_group_ids["talliant_interview_recorder_egress_develop_sg"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-c5sijxwtlkxfxs5l"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-interview-recorder-egress-develop-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_interview_redis_develop_service" = {
      name                               = "talliant-interview-redis-develop-service"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-interview-redis-develop:8"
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.dev_security_groups.security_group_ids["redis_develop_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-c5sijxwtlkxfxs5l"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-interview-redis-develop-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "6379"
              discovery_name = "6379"
              client_alias = [
                {
                  port     = 6379
                  dns_name = "redis-6379"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_kokoro_tts_dev_service" = {
      name                               = "talliant-kokoro-tts-dev-service"
      cluster_key                        = "livekit_interview_develop"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-kokoro-tts-dev:36"
      desired_count                      = 2
      platform_version                   = local.platform_versions.fargate.pinned
      health_check_grace_period_seconds  = 15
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
          security_groups  = ["sg-04cf72df424040dfd"]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.dev_load_balancers.target_group_arns["develop_kokoro_tts_tg"]
          container_name   = "talliant-kokoro-tts-dev"
          container_port   = 8005
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-c5sijxwtlkxfxs5l"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-kokoro-tts-dev-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "8005"
              discovery_name = "kokoro"
              client_alias = [
                {
                  port     = 8005
                  dns_name = "kokoro.talliant-interview-develop"
                },
              ]
            },
          ]
        },
      ]
    }
  }

  ecs_task_definition = {
    "talliantweb_dev_task_48" = {
      family                   = "Talliantweb-dev-task"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["Talliantweb-dev-task:48"]
      expected_containers      = local.expected_containers["Talliantweb-dev-task:48"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "livekit_agent_develop_230" = {
      family                   = "livekit-agent-develop"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["livekit-agent-develop:230"]
      expected_containers      = local.expected_containers["livekit-agent-develop:230"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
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
                  iam             = "DISABLED"
                },
              ]
            },
          ]
        },
      ]
    }
    "livekit_server_develop_20" = {
      family                   = "livekit-server-develop"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/livekit_server_develop_20.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["livekit-server-develop:20"] : {
          name  = name
          value = var.ecs_environment["livekit-server-develop:20"][name]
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
    "livekit_ui_develop_54" = {
      family                   = "livekit-ui-develop"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["livekit-ui-develop:54"]
      expected_containers      = local.expected_containers["livekit-ui-develop:54"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_interview_recorder_egress_develop_52" = {
      family                   = "talliant-interview-recorder-egress-develop"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-interview-recorder-egress-develop:52"]
      expected_containers      = local.expected_containers["talliant-interview-recorder-egress-develop:52"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "ARM64"
        },
      ]
      volume = [
        {
          name = "egress-efs-storage"
          efs_volume_configuration = [
            {
              file_system_id          = "fs-08a9816b806446ec9"
              root_directory          = "/"
              transit_encryption      = "ENABLED"
              transit_encryption_port = 2049
              authorization_config = [
                {
                  access_point_id = "fsap-005cc7b900511142e"
                  iam             = "ENABLED"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_interview_redis_develop_8" = {
      family                   = "talliant-interview-redis-develop"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = file("${path.module}/containers/talliant_interview_redis_develop_8.json")
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_kokoro_tts_dev_36" = {
      family                   = "talliant-kokoro-tts-dev"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-kokoro-tts-dev:36"]
      expected_containers      = local.expected_containers["talliant-kokoro-tts-dev:36"]
      tags                     = {}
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
                  iam             = "DISABLED"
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

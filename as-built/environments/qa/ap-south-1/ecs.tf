locals {
  expected_containers = jsondecode(file("${path.module}/containers/expected.json"))
  ecs_environment_names = {
    "talliant-kokoro-tts-qa-service:8"         = ["KOKORO_MAX_CONCURRENT", "KOKORO_VOICE"]
    "talliant-qa-interview-recorder-egress:19" = ["EGRESS_CONFIG_FILE", "REDIS_ADDRESS", "WS_URL"]
    "talliant-qa-livekit-server-task:12"       = ["LIVEKIT_KEYS", "LIVEKIT_REDIS_ADDRESS", "LIVEKIT_LOG_LEVEL"]
  }

  ecs_cluster = {
    "talliant_qa_ecs_cluster" = {
      name = "talliant-qa-ecs-cluster"
      tags = {}
      setting = [
        {
          name  = "containerInsights"
          value = "enabled"
        },
      ]
    }
  }

  ecs_cluster_capacity_providers = {
    "talliant_qa_ecs_cluster" = {
      cluster_key        = "talliant_qa_ecs_cluster"
      capacity_providers = ["FARGATE", "FARGATE_SPOT"]
    }
  }

  ecs_service = {
    "talliant_kokoro_tts_qa_service" = {
      name                               = "talliant-kokoro-tts-qa-service"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-kokoro-tts-qa-service:8"
      desired_count                      = 0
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
          security_groups  = ["sg-04cf72df424040dfd"]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-7ommt5anpmyil43e"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-kokoro-tts-qa-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "8005"
              discovery_name = "kokoro"
              client_alias = [
                {
                  port     = 8005
                  dns_name = "kokoro.talliant-interview-qa"
                },
              ]
            },
          ]
        },
      ]
    }
    "talliant_qa_interview_recorder_egress_service" = {
      name                               = "talliant-qa-interview-recorder-egress-service"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-qa-interview-recorder-egress:19"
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
          subnets          = ["subnet-00c7499357434f3b0", "subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.qa_security_groups.security_group_ids["talliant_qa_egress_recorder_sg"]]
          assign_public_ip = false
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-7ommt5anpmyil43e"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-qa-interview-recorder-egress-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_qa_interview_ui_svc" = {
      name                               = "talliant-qa-interview-ui-svc"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-qa-interview-ui:33"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 0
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = ["sg-0b0ef8888fdfdb535"]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.qa_load_balancers.target_group_arns["talliant_qa_interview_ui_tg"]
          container_name   = "interview-ui"
          container_port   = 80
        },
      ]
    }
    "talliant_qa_livekit_agent_task_service" = {
      name                               = "talliant-qa-livekit-agent-task-service"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-qa-livekit-agent-task:86"
      desired_count                      = 0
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
          subnets          = ["subnet-018980cfb3d13b5b4", "subnet-09d2df39696e55937"]
          security_groups  = [module.qa_security_groups.security_group_ids["talliant_qa_agent_sg"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-7ommt5anpmyil43e"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-qa-livekit-agent-task-service", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
        },
      ]
    }
    "talliant_qa_livekit_server" = {
      name                               = "talliant-qa-livekit-server"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-qa-livekit-server-task:12"
      desired_count                      = 0
      launch_type                        = "FARGATE"
      platform_version                   = local.platform_versions.fargate.current
      health_check_grace_period_seconds  = 500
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
          subnets          = ["subnet-00c7499357434f3b0", "subnet-02e925854c50fd618"]
          security_groups  = ["sg-03eed5f3527cef679", module.qa_security_groups.security_group_ids["talliant_qa_livekit_ecs_sg"]]
          assign_public_ip = true
        },
      ]
      load_balancer = [
        {
          target_group_arn = module.qa_load_balancers.target_group_arns["talliant_qa_nlb_7880_tcp"]
          container_name   = "livekit-server"
          container_port   = 7880
        },
        {
          target_group_arn = module.qa_load_balancers.target_group_arns["talliant_qa_nlb_50000_udp"]
          container_name   = "livekit-server"
          container_port   = 50000
        },
        {
          target_group_arn = module.qa_load_balancers.target_group_arns["talliant_qa_nlb_7881_tcp"]
          container_name   = "livekit-server"
          container_port   = 7881
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-7ommt5anpmyil43e"
          log_configuration = [
            {
              log_driver = "awslogs"
              options    = { "awslogs-group" = "/ecs/talliant-qa-livekit-server", "awslogs-create-group" = "true", "awslogs-region" = "ap-south-1", "awslogs-stream-prefix" = "ecs" }
            },
          ]
          service = [
            {
              port_name      = "livekit-server-7880-tcp"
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
    "talliant_qa_redis_service" = {
      name                               = "talliant-qa-redis-service"
      cluster_key                        = "talliant_qa_ecs_cluster"
      task_definition                    = "arn:aws:ecs:ap-south-1:${local.aws_account_id}:task-definition/talliant-qa-redis:12"
      desired_count                      = 0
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
          security_groups  = [module.qa_security_groups.security_group_ids["talliant_qa_redis_sg"]]
          assign_public_ip = true
        },
      ]
      service_connect_configuration = [
        {
          enabled   = true
          namespace = "arn:aws:servicediscovery:ap-south-1:${local.aws_account_id}:namespace/ns-7ommt5anpmyil43e"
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
  }

  ecs_task_definition = {
    "talliant_kokoro_tts_qa_service_8" = {
      family                   = "talliant-kokoro-tts-qa-service"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_kokoro_tts_qa_service_8.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-kokoro-tts-qa-service:8"] : {
          name  = name
          value = var.ecs_environment["talliant-kokoro-tts-qa-service:8"][name]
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
    "talliant_qa_interview_recorder_egress_19" = {
      family                   = "talliant-qa-interview-recorder-egress"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_qa_interview_recorder_egress_19.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-qa-interview-recorder-egress:19"] : {
          name  = name
          value = var.ecs_environment["talliant-qa-interview-recorder-egress:19"][name]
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
          name = "egressvol-qa"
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
    "talliant_qa_interview_ui_33" = {
      family                   = "talliant-qa-interview-ui"
      cpu                      = "1024"
      memory                   = "3072"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-qa-interview-ui:33"]
      expected_containers      = local.expected_containers["talliant-qa-interview-ui:33"]
      tags                     = {}
      runtime_platform = [
        {
          operating_system_family = "LINUX"
          cpu_architecture        = "X86_64"
        },
      ]
    }
    "talliant_qa_livekit_agent_task_86" = {
      family                   = "talliant-qa-livekit-agent-task"
      cpu                      = "4096"
      memory                   = "8192"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = var.ecs_container_definitions["talliant-qa-livekit-agent-task:86"]
      expected_containers      = local.expected_containers["talliant-qa-livekit-agent-task:86"]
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
      ]
    }
    "talliant_qa_livekit_server_task_12" = {
      family                   = "talliant-qa-livekit-server-task"
      cpu                      = "2048"
      memory                   = "4096"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      task_role_arn            = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole"
      requires_compatibilities = ["FARGATE"]
      container_definitions = jsonencode([for container in jsondecode(file("${path.module}/containers/talliant_qa_livekit_server_task_12.json")) : merge(container, {
        environment = [for name in local.ecs_environment_names["talliant-qa-livekit-server-task:12"] : {
          name  = name
          value = var.ecs_environment["talliant-qa-livekit-server-task:12"][name]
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
    "talliant_qa_redis_12" = {
      family                   = "talliant-qa-redis"
      cpu                      = "1024"
      memory                   = "2048"
      network_mode             = "awsvpc"
      execution_role_arn       = "arn:aws:iam::${local.aws_account_id}:role/ecsTaskExecutionRole-redis"
      requires_compatibilities = ["FARGATE"]
      container_definitions    = file("${path.module}/containers/talliant_qa_redis_12.json")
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
  source                         = "../../../modules/ecs"
  adoption_approved              = var.adoption_approved
  ecs_cluster                    = local.ecs_cluster
  ecs_cluster_capacity_providers = local.ecs_cluster_capacity_providers
  ecs_service                    = local.ecs_service
  ecs_task_definition            = local.ecs_task_definition
}

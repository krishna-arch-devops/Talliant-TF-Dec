resource "aws_ecs_service" "this" {
  for_each = var.ecs_service

  name                               = each.value.name
  cluster                            = each.value.cluster_key == null ? each.value.cluster : aws_ecs_cluster.this[each.value.cluster_key].arn
  task_definition                    = each.value.task_definition
  desired_count                      = each.value.desired_count
  platform_version                   = each.value.platform_version
  health_check_grace_period_seconds  = each.value.health_check_grace_period_seconds
  scheduling_strategy                = each.value.scheduling_strategy
  enable_ecs_managed_tags            = each.value.enable_ecs_managed_tags
  propagate_tags                     = each.value.propagate_tags
  enable_execute_command             = each.value.enable_execute_command
  availability_zone_rebalancing      = each.value.availability_zone_rebalancing
  deployment_minimum_healthy_percent = each.value.deployment_minimum_healthy_percent
  deployment_maximum_percent         = each.value.deployment_maximum_percent
  dynamic "capacity_provider_strategy" {
    for_each = each.value.capacity_provider_strategy
    content {
      capacity_provider = capacity_provider_strategy.value.capacity_provider
      base              = capacity_provider_strategy.value.base
      weight            = capacity_provider_strategy.value.weight
    }
  }
  dynamic "deployment_circuit_breaker" {
    for_each = each.value.deployment_circuit_breaker
    content {
      enable   = deployment_circuit_breaker.value.enable
      rollback = deployment_circuit_breaker.value.rollback
    }
  }
  dynamic "deployment_controller" {
    for_each = each.value.deployment_controller
    content {
      type = deployment_controller.value.type
    }
  }
  dynamic "network_configuration" {
    for_each = each.value.network_configuration
    content {
      subnets          = network_configuration.value.subnets
      security_groups  = network_configuration.value.security_groups
      assign_public_ip = network_configuration.value.assign_public_ip
    }
  }
  dynamic "load_balancer" {
    for_each = each.value.load_balancer
    content {
      target_group_arn = load_balancer.value.target_group_arn
      container_name   = load_balancer.value.container_name
      container_port   = load_balancer.value.container_port
    }
  }
  dynamic "service_connect_configuration" {
    for_each = each.value.service_connect_configuration
    content {
      enabled   = service_connect_configuration.value.enabled
      namespace = service_connect_configuration.value.namespace
      dynamic "log_configuration" {
        for_each = service_connect_configuration.value.log_configuration
        content {
          log_driver = log_configuration.value.log_driver
          options    = log_configuration.value.options
        }
      }
      dynamic "service" {
        for_each = service_connect_configuration.value.service
        content {
          port_name      = service.value.port_name
          discovery_name = service.value.discovery_name
          dynamic "client_alias" {
            for_each = service.value.client_alias
            content {
              port     = client_alias.value.port
              dns_name = client_alias.value.dns_name
            }
          }
        }
      }
    }
  }
  launch_type = each.value.launch_type
  tags        = each.value.tags

  lifecycle {
    prevent_destroy = true
    # Operations controls capacity and the release controller selects revisions.
    ignore_changes = [desired_count, task_definition]
  }
}

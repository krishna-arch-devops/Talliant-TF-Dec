variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "ecs_cluster" {
  type = map(object({
    name = string
    tags = optional(map(string))
    setting = optional(list(object({
      name  = string
      value = string
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "ecs_cluster_capacity_providers" {
  type = map(object({
    cluster_key        = string
    capacity_providers = optional(set(string))
  }))
  default  = {}
  nullable = false
}

variable "ecs_service" {
  description = "Use cluster_key for a local cluster or cluster for an external ARN. Release and scaling controllers own task revision and desired count."
  type = map(object({
    name                               = string
    cluster_key                        = optional(string)
    cluster                            = optional(string)
    task_definition                    = optional(string)
    desired_count                      = optional(number)
    platform_version                   = optional(string)
    health_check_grace_period_seconds  = optional(number)
    scheduling_strategy                = optional(string)
    enable_ecs_managed_tags            = optional(bool)
    propagate_tags                     = optional(string)
    enable_execute_command             = optional(bool)
    availability_zone_rebalancing      = optional(string)
    deployment_minimum_healthy_percent = optional(number)
    deployment_maximum_percent         = optional(number)
    capacity_provider_strategy = optional(list(object({
      capacity_provider = string
      base              = optional(number)
      weight            = optional(number)
    })), [])
    deployment_circuit_breaker = optional(list(object({
      enable   = bool
      rollback = bool
    })), [])
    deployment_controller = optional(list(object({
      type = optional(string)
    })), [])
    network_configuration = optional(list(object({
      subnets          = set(string)
      security_groups  = optional(set(string))
      assign_public_ip = optional(bool)
    })), [])
    load_balancer = optional(list(object({
      target_group_arn = optional(string)
      container_name   = string
      container_port   = number
    })), [])
    service_connect_configuration = optional(list(object({
      enabled   = bool
      namespace = optional(string)
      log_configuration = optional(list(object({
        log_driver = string
        options    = optional(map(string))
      })), [])
      service = optional(list(object({
        port_name      = string
        discovery_name = optional(string)
        client_alias = optional(list(object({
          port     = number
          dns_name = optional(string)
        })), [])
      })), [])
    })), [])
    launch_type = optional(string)
    tags        = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "ecs_task_definition" {
  description = "Task revision snapshots. For external container JSON, expected_containers pins the observed interface."
  type = map(object({
    family                   = string
    cpu                      = optional(string)
    memory                   = optional(string)
    network_mode             = optional(string)
    execution_role_arn       = optional(string)
    task_role_arn            = optional(string)
    requires_compatibilities = optional(set(string))
    container_definitions    = string
    expected_containers = optional(map(object({
      image       = string
      environment = set(string)
      secrets     = map(string)
    })))
    tags = optional(map(string))
    runtime_platform = optional(list(object({
      operating_system_family = optional(string)
      cpu_architecture        = optional(string)
    })), [])
    volume = optional(list(object({
      name = string
      efs_volume_configuration = optional(list(object({
        file_system_id     = string
        root_directory     = optional(string)
        transit_encryption = optional(string)
        authorization_config = optional(list(object({
          access_point_id = optional(string)
          iam             = optional(string)
        })), [])
        transit_encryption_port = optional(number)
      })), [])
    })), [])
    ephemeral_storage = optional(list(object({
      size_in_gib = number
    })), [])
  }))
  default   = {}
  nullable  = false
  sensitive = true

  validation {
    condition = try(alltrue([for task in values(var.ecs_task_definition) : task.expected_containers == null ? true : (
      length(jsondecode(task.container_definitions)) == length(task.expected_containers) &&
      toset([for c in jsondecode(task.container_definitions) : c.name]) == toset(keys(task.expected_containers)) &&
      alltrue([for c in jsondecode(task.container_definitions) : (
        c.image == task.expected_containers[c.name].image &&
        jsonencode(toset([for entry in coalesce(try(c.environment, null), []) : entry.name])) == jsonencode(task.expected_containers[c.name].environment) &&
        jsonencode({ for entry in coalesce(try(c.secrets, null), []) : entry.name => entry.valueFrom }) == jsonencode(task.expected_containers[c.name].secrets)
      )])
    )]), false)
    error_message = "Container names, images, environment names and secret references must match containers/expected.json."
  }
}

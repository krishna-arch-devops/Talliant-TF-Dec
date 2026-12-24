variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "internet_gateway" {
  type = map(object({
    vpc_key = optional(string)
    tags    = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "nat_gateway" {
  description = "Regional gateways use vpc_key. Zonal gateways reference a local subnet and address allocation."
  type = map(object({
    subnet_key        = optional(string)
    connectivity_type = optional(string)
    eip_key           = optional(string)
    tags              = optional(map(string))
    vpc_key           = optional(string)
    availability_mode = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "route" {
  description = "Routes select a local route table and gateway keys or a transit gateway ID owned outside this module."
  type = map(object({
    route_table_key        = string
    destination_cidr_block = optional(string)
    nat_gateway_key        = optional(string)
    internet_gateway_key   = optional(string)
    transit_gateway_id     = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "route_table" {
  type = map(object({
    vpc_key = string
    tags    = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "route_table_association" {
  type = map(object({
    route_table_key = string
    subnet_key      = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "subnet" {
  type = map(object({
    vpc_key                         = string
    cidr_block                      = optional(string)
    availability_zone               = optional(string)
    map_public_ip_on_launch         = optional(bool)
    assign_ipv6_address_on_creation = optional(bool)
    enable_dns64                    = optional(bool)
    tags                            = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "vpc" {
  type = map(object({
    cidr_block       = optional(string)
    instance_tenancy = optional(string)
    tags             = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "eip" {
  type = map(object({
    domain = optional(string)
    tags   = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "flow_log" {
  type = map(object({
    traffic_type             = optional(string)
    log_destination          = optional(string)
    log_destination_type     = optional(string)
    log_format               = optional(string)
    max_aggregation_interval = optional(number)
    vpc_key                  = optional(string)
    tags                     = optional(map(string))
    destination_options = optional(list(object({
      file_format                = optional(string)
      hive_compatible_partitions = optional(bool)
      per_hour_partition         = optional(bool)
    })), [])
  }))
  default  = {}
  nullable = false
}

variable "vpc_endpoint" {
  description = "Gateway endpoints list the local route_table_keys that own endpoint associations."
  type = map(object({
    vpc_key           = string
    service_name      = optional(string)
    vpc_endpoint_type = optional(string)
    route_table_keys  = optional(set(string), [])
    policy            = optional(string)
    tags              = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "adoption_approved" {
  description = "Explicit root approval is required before managing existing resources."
  type        = bool
  nullable    = false

  validation {
    condition     = var.adoption_approved
    error_message = "This root is closed for adoption."
  }
}

variable "security_group" {
  type = map(object({
    name        = optional(string)
    description = optional(string)
    vpc_id      = optional(string)
    tags        = optional(map(string))
  }))
  default  = {}
  nullable = false
}

variable "vpc_security_group_egress_rule" {
  description = "Egress rules select a local security_group_key. Peers may use a local referenced_group_key or external group ID."
  type = map(object({
    ip_protocol                  = string
    cidr_ipv4                    = optional(string)
    security_group_key           = string
    tags                         = optional(map(string))
    from_port                    = optional(number)
    to_port                      = optional(number)
    description                  = optional(string)
    referenced_group_key         = optional(string)
    referenced_security_group_id = optional(string)
  }))
  default  = {}
  nullable = false
}

variable "vpc_security_group_ingress_rule" {
  description = "Ingress rules select a local security_group_key. Peers may use a local referenced_group_key or external group ID."
  type = map(object({
    ip_protocol                  = string
    security_group_key           = string
    referenced_group_key         = optional(string)
    referenced_security_group_id = optional(string)
    tags                         = optional(map(string))
    from_port                    = optional(number)
    to_port                      = optional(number)
    cidr_ipv4                    = optional(string)
    cidr_ipv6                    = optional(string)
    description                  = optional(string)
  }))
  default  = {}
  nullable = false
}

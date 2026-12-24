locals {
  internet_gateway = {
    "talliantprod_igw" = {
      vpc_key = "talliantprod_vpc"
      tags    = { "Name" = "talliantprod-igw" }
    }
  }

  nat_gateway = {
    "talliantprod_nat" = {
      subnet_key        = "talliantprod_public_0"
      connectivity_type = "public"
      eip_key           = "prod_nat"
      tags              = { "Name" = "talliantprod-nat" }
    }
  }

  route = {
    "talliantprod_private_rt_0_0_0_0_0" = {
      route_table_key        = "talliantprod_private_rt"
      destination_cidr_block = "0.0.0.0/0"
      nat_gateway_key        = "talliantprod_nat"
    }
    "talliantprod_public_rt_0_0_0_0_0" = {
      route_table_key        = "talliantprod_public_rt"
      destination_cidr_block = "0.0.0.0/0"
      internet_gateway_key   = "talliantprod_igw"
    }
  }

  route_table = {
    "talliantprod_private_rt" = {
      vpc_key = "talliantprod_vpc"
      tags    = { "Name" = "talliantprod-private-rt" }
    }
    "talliantprod_public_rt" = {
      vpc_key = "talliantprod_vpc"
      tags    = { "Name" = "talliantprod-public-rt" }
    }
  }

  route_table_association = {
    "talliantprod_private_rt_subnet_0394fb3c48b8927a5" = {
      route_table_key = "talliantprod_private_rt"
      subnet_key      = "talliantprod_private_0"
    }
    "talliantprod_private_rt_subnet_0690e7d6eef49b15d" = {
      route_table_key = "talliantprod_private_rt"
      subnet_key      = "talliantprod_private_1"
    }
    "talliantprod_public_rt_subnet_0f82bcaa982053f30" = {
      route_table_key = "talliantprod_public_rt"
      subnet_key      = "talliantprod_public_1"
    }
    "talliantprod_public_rt_subnet_02b9288585e7831c7" = {
      route_table_key = "talliantprod_public_rt"
      subnet_key      = "talliantprod_public_0"
    }
  }

  subnet = {
    "talliantprod_private_1" = {
      vpc_key                         = "talliantprod_vpc"
      cidr_block                      = "10.70.11.0/24"
      availability_zone               = "us-east-1b"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "talliantprod-private-1" }
    }
    "talliantprod_private_0" = {
      vpc_key                         = "talliantprod_vpc"
      cidr_block                      = "10.70.10.0/24"
      availability_zone               = "us-east-1a"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "talliantprod-private-0" }
    }
    "talliantprod_public_0" = {
      vpc_key                         = "talliantprod_vpc"
      cidr_block                      = "10.70.1.0/24"
      availability_zone               = "us-east-1a"
      map_public_ip_on_launch         = true
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "talliantprod-public-0" }
    }
    "talliantprod_public_1" = {
      vpc_key                         = "talliantprod_vpc"
      cidr_block                      = "10.70.2.0/24"
      availability_zone               = "us-east-1b"
      map_public_ip_on_launch         = true
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "talliantprod-public-1" }
    }
  }

  vpc = {
    "talliantprod_vpc" = {
      cidr_block       = "10.70.0.0/16"
      instance_tenancy = "default"
      tags             = { "Name" = "talliantprod-vpc" }
    }
  }

  eip = {
    "prod_nat" = {
      domain = "vpc"
      tags   = {}
    }
  }
}

module "prod_networking" {
  source                  = "../../../modules/networking"
  adoption_approved       = var.adoption_approved
  internet_gateway        = local.internet_gateway
  nat_gateway             = local.nat_gateway
  route                   = local.route
  route_table             = local.route_table
  route_table_association = local.route_table_association
  subnet                  = local.subnet
  vpc                     = local.vpc
  eip                     = local.eip
}

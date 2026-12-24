locals {
  internet_gateway = {
    "talliant_internetgateway" = {
      vpc_key = "talliantmum_vpc"
      tags    = { "Name" = "talliant-internetgateway" }
    }
  }

  nat_gateway = {
    "talliant_nat_lvkt_01" = {
      vpc_key           = "talliantmum_vpc"
      availability_mode = "regional"
      connectivity_type = "public"
      tags              = { "Name" = "talliant-nat-lvkt-01" }
    }
  }

  subnet = {
    "public_subnet_1" = {
      vpc_key                         = "talliantmum_vpc"
      cidr_block                      = "10.0.1.0/24"
      availability_zone               = "ap-south-1a"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "public-subnet-1" }
    }
    "public_subnet_2" = {
      vpc_key                         = "talliantmum_vpc"
      cidr_block                      = "10.0.2.0/24"
      availability_zone               = "ap-south-1b"
      map_public_ip_on_launch         = true
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "public-subnet-2" }
    }
    "private_subnet_1" = {
      vpc_key                         = "talliantmum_vpc"
      cidr_block                      = "10.0.3.0/24"
      availability_zone               = "ap-south-1a"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "private-subnet-1" }
    }
    "private_subnet_2" = {
      vpc_key                         = "talliantmum_vpc"
      cidr_block                      = "10.0.4.0/24"
      availability_zone               = "ap-south-1b"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Name" = "private-subnet-2" }
    }
  }

  vpc = {
    "talliantmum_vpc" = {
      cidr_block       = "10.0.0.0/16"
      instance_tenancy = "default"
      tags             = { "Name" = "talliantmum-vpc" }
    }
  }

  route_table = {
    "private" = {
      vpc_key = "talliantmum_vpc"
      tags    = { "Name" = "tall-private-rt-1" }
    }
    "public" = {
      vpc_key = "talliantmum_vpc"
      tags    = { "Name" = "tall-public-rt-1" }
    }
  }

  route_table_association = {
    "private_subnet-018980cfb3d13b5b4" = {
      route_table_key = "private"
      subnet_key      = "private_subnet_1"
    }
    "private_subnet-09d2df39696e55937" = {
      route_table_key = "private"
      subnet_key      = "private_subnet_2"
    }
    "public_subnet-02e925854c50fd618" = {
      route_table_key = "public"
      subnet_key      = "public_subnet_2"
    }
    "public_subnet-00c7499357434f3b0" = {
      route_table_key = "public"
      subnet_key      = "public_subnet_1"
    }
  }

  route = {
    "private_0.0.0.0/0" = {
      route_table_key        = "private"
      destination_cidr_block = "0.0.0.0/0"
      nat_gateway_key        = "talliant_nat_lvkt_01"
    }
    "public_192.168.2.0/24" = {
      route_table_key        = "public"
      destination_cidr_block = "192.168.2.0/24"
      transit_gateway_id     = "tgw-04971504126f09cb4"
    }
    "public_192.168.10.0/24" = {
      route_table_key        = "public"
      destination_cidr_block = "192.168.10.0/24"
      transit_gateway_id     = "tgw-04971504126f09cb4"
    }
    "public_192.168.116.0/24" = {
      route_table_key        = "public"
      destination_cidr_block = "192.168.116.0/24"
      transit_gateway_id     = "tgw-04971504126f09cb4"
    }
    "public_0.0.0.0/0" = {
      route_table_key        = "public"
      destination_cidr_block = "0.0.0.0/0"
      internet_gateway_key   = "talliant_internetgateway"
    }
  }
}

module "shared_networking" {
  source                  = "../../../modules/networking"
  adoption_approved       = var.adoption_approved
  internet_gateway        = local.internet_gateway
  nat_gateway             = local.nat_gateway
  subnet                  = local.subnet
  vpc                     = local.vpc
  route_table             = local.route_table
  route_table_association = local.route_table_association
  route                   = local.route
}

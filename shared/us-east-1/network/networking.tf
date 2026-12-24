locals {
  eip = {
    "talliantqa_nat_eip" = {
      domain = "vpc"
      tags   = { "Name" = "talliantqa-nat-eip", "Owner" = "Vijay", "Environment" = "talliantqa", "ManagedBy" = "terraform" }
    }
  }

  flow_log = {
    "talliant_vpc_qa" = {
      traffic_type             = "ALL"
      log_destination          = "arn:aws:s3:::seceon-talliant"
      log_destination_type     = "s3"
      log_format               = "$${version} $${account-id} $${interface-id} $${srcaddr} $${dstaddr} $${srcport} $${dstport} $${protocol} $${packets} $${bytes} $${start} $${end} $${action} $${log-status} $${tcp-flags}"
      max_aggregation_interval = 600
      vpc_key                  = "talliantqa_vpc"
      tags                     = { "Name" = "talliant-vpc-qa" }
      destination_options = [
        {
          file_format                = "plain-text"
          hive_compatible_partitions = false
          per_hour_partition         = false
        },
      ]
    }
  }

  internet_gateway = {
    "talliantqa_igw" = {
      vpc_key = "talliantqa_vpc"
      tags    = { "Owner" = "Vijay", "ManagedBy" = "terraform", "Environment" = "talliantqa", "Name" = "talliantqa-igw" }
    }
  }

  nat_gateway = {
    "talliantqa_nat" = {
      subnet_key        = "talliantqa_public_0"
      connectivity_type = "public"
      eip_key           = "talliantqa_nat_eip"
      tags              = { "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform", "Name" = "talliantqa-nat" }
    }
  }

  route = {
    "talliantqa_public_rt_0_0_0_0_0" = {
      route_table_key        = "talliantqa_public_rt"
      destination_cidr_block = "0.0.0.0/0"
      internet_gateway_key   = "talliantqa_igw"
    }
    "talliantqa_private_rt_0_0_0_0_0" = {
      route_table_key        = "talliantqa_private_rt"
      destination_cidr_block = "0.0.0.0/0"
      nat_gateway_key        = "talliantqa_nat"
    }
  }

  route_table = {
    "talliantqa_public_rt" = {
      vpc_key = "talliantqa_vpc"
      tags    = { "Environment" = "talliantqa", "ManagedBy" = "terraform", "Owner" = "Vijay", "Name" = "talliantqa-public-rt" }
    }
    "talliantqa_private_rt" = {
      vpc_key = "talliantqa_vpc"
      tags    = { "Name" = "talliantqa-private-rt", "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform" }
    }
  }

  route_table_association = {
    "talliantqa_public_rt_subnet_0a499b00d51676134" = {
      route_table_key = "talliantqa_public_rt"
      subnet_key      = "talliantqa_public_0"
    }
    "talliantqa_public_rt_subnet_0b7b2edb98ed6b264" = {
      route_table_key = "talliantqa_public_rt"
      subnet_key      = "talliantqa_public_1"
    }
    "talliantqa_private_rt_subnet_00bcad53e0af8aa91" = {
      route_table_key = "talliantqa_private_rt"
      subnet_key      = "talliantqa_private_0"
    }
    "talliantqa_private_rt_subnet_0db9df75a652acf49" = {
      route_table_key = "talliantqa_private_rt"
      subnet_key      = "talliantqa_private_1"
    }
  }

  subnet = {
    "talliantqa_private_1" = {
      vpc_key                         = "talliantqa_vpc"
      cidr_block                      = "10.60.3.0/24"
      availability_zone               = "us-east-1b"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "ManagedBy" = "terraform", "Name" = "talliantqa-private-1", "Environment" = "talliantqa", "Owner" = "Vijay" }
    }
    "talliantqa_private_0" = {
      vpc_key                         = "talliantqa_vpc"
      cidr_block                      = "10.60.2.0/24"
      availability_zone               = "us-east-1a"
      map_public_ip_on_launch         = false
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "ManagedBy" = "terraform", "Name" = "talliantqa-private-0", "Environment" = "talliantqa", "Owner" = "Vijay" }
    }
    "talliantqa_public_0" = {
      vpc_key                         = "talliantqa_vpc"
      cidr_block                      = "10.60.0.0/24"
      availability_zone               = "us-east-1a"
      map_public_ip_on_launch         = true
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform", "Name" = "talliantqa-public-0" }
    }
    "talliantqa_public_1" = {
      vpc_key                         = "talliantqa_vpc"
      cidr_block                      = "10.60.1.0/24"
      availability_zone               = "us-east-1b"
      map_public_ip_on_launch         = true
      assign_ipv6_address_on_creation = false
      enable_dns64                    = false
      tags                            = { "Owner" = "Vijay", "ManagedBy" = "terraform", "Environment" = "talliantqa", "Name" = "talliantqa-public-1" }
    }
  }

  vpc = {
    "talliantqa_vpc" = {
      cidr_block       = "10.60.0.0/16"
      instance_tenancy = "default"
      tags             = { "Name" = "talliantqa-vpc", "Environment" = "talliantqa", "Owner" = "Vijay", "ManagedBy" = "terraform" }
    }
  }

  vpc_endpoint = {
    "dev_qa_s3" = {
      vpc_key           = "talliantqa_vpc"
      service_name      = "com.amazonaws.us-east-1.s3"
      vpc_endpoint_type = "Gateway"
      route_table_keys  = ["talliantqa_private_rt"]
      policy            = "{\"Version\":\"2008-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":\"*\",\"Action\":\"*\",\"Resource\":\"*\"}]}"
      tags              = { "dev-qa" = "talliant-s3-gateway" }
    }
  }
}

module "shared_networking" {
  source                  = "../../../modules/networking"
  adoption_approved       = var.adoption_approved
  eip                     = local.eip
  flow_log                = local.flow_log
  internet_gateway        = local.internet_gateway
  nat_gateway             = local.nat_gateway
  route                   = local.route
  route_table             = local.route_table
  route_table_association = local.route_table_association
  subnet                  = local.subnet
  vpc                     = local.vpc
  vpc_endpoint            = local.vpc_endpoint
}

output "subnet_ids" {
  value = { for key, item in aws_subnet.this : key => item.id }
}

output "vpc_ids" {
  value = { for key, item in aws_vpc.this : key => item.id }
}

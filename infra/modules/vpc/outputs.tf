output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "VPC CIDR block"
  value       = aws_vpc.this.cidr_block
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.this.id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs by AZ"
  value = {
    for az, subnet in aws_subnet.public : az => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs by AZ"
  value = {
    for az, subnet in aws_subnet.private : az => subnet.id
  }
}

output "nat_gateway_ids" {
  description = "NAT gateway IDs by AZ"
  value = {
    for az, nat in aws_nat_gateway.this : az => nat.id
  }
}

output "private_route_table_ids" {
  description = "Private route table IDs by AZ"
  value = {
    for az, rt in aws_route_table.private : az => rt.id
  }
}
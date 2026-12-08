
# VPC ID
output "vpc_id" {
  value       = aws_vpc.vpc.id
  description = "The ID of the VPC"
}

# Internet Gateway ID
output "internet_gateway_id" {
  value       = aws_internet_gateway.igw.id
  description = "The ID of the Internet Gateway"
}

# All subnet IDs
output "subnet_ids" {
  value = {
    for key, subnet in aws_subnet.subnets :
    key => subnet.id
  }
  description = "IDs of all public and private subnets"
}

# Public route table ID
output "public_route_table_id" {
  value       = aws_route_table.table["publicRT"].id
  description = "The ID of the public route table"
}

# Private route table ID
output "private_route_table_id" {
  value       = aws_route_table.table["privateRT"].id
  description = "The ID of the private route table"
}

# NAT Gateway ID
output "nat_gateway_id" {
  value       = aws_nat_gateway.nat.id
  description = "The ID of the NAT Gateway"
}

# Elastic IP
output "nat_eip" {
  value       = aws_eip.lb.public_ip
  description = "The public IP allocated to the NAT Gateway"
}

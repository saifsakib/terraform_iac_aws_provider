output "vpc_id" {
   description = "ID of the created VPC"
   value = aws_vpc.main.id 
}

output "public_subnet_ids" {
   description = "IDs of the created Public Subnets"
   value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
   description = "IDs of the created Private Subnets"
   value = aws_subnet.private[*].id 
}

output "internet_gateway_id" {
    description = "ID of the created internet gateway"
    value = aws_internet_gateway.main.id
}

output "elastic_ip" {
    description = "IP of the created nat gateway"
    value = aws_eip.nat[*].public_ip
}

output "nat_gateway_id" {
    description = "ID of the created nat gateway"
    value = aws_nat_gateway.main[*].id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public[*].id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = aws_route_table.private[*].id
}

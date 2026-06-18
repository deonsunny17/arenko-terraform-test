output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.vpc.id
}

output "subnets" {
  description = "Map of subnet IDs"
  value = {
    public-1   = aws_subnet.public-1.id
    public-2   = aws_subnet.public-2.id
    web-1      = aws_subnet.web-1.id
    web-2      = aws_subnet.web-2.id
    database-1 = aws_subnet.database-1.id
    database-2 = aws_subnet.database-2.id
  }
}

output "igw_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

output "nat_gateway_ids" {
  description = "Map of NAT Gateway IDs per AZ"
  value = {
    az-a = aws_nat_gateway.nat-az-a.id
    az-b = aws_nat_gateway.nat-az-b.id
  }
}

output "nat_eip_public_ips" {
  description = "Map of NAT Gateway Elastic IP public addresses per AZ"
  value = {
    az-a = aws_eip.nat_a.public_ip
    az-b = aws_eip.nat_b.public_ip
  }
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "Map of private route table IDs per AZ"
  value = {
    az-a = aws_route_table.rt_aza.id
    az-b = aws_route_table.rt_azb.id
  }
}

output "lb_security_group_id" {
  description = "ID of the load balancer security group"
  value       = aws_security_group.lb.id
}

output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = aws_subnet.private[*].id
}

output "nat_gateway_ids" {
  description = "IDs of the NAT Gateways"
  value       = aws_nat_gateway.main[*].id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value       = aws_route_table.private[*].id
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.main.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.main.public_dns
}

output "ssh_connection_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ~/.ssh/my_m3_macbook ec2-user@${aws_instance.main.public_ip}"
}

output "api_gateway_url" {
  description = "API Gateway URL"
  value       = aws_apigatewayv2_api.main.api_endpoint
}

output "api_test_endpoint" {
  description = "API Gateway test endpoint URL"
  value       = "${aws_apigatewayv2_api.main.api_endpoint}/test"
}

output "alb_dns_name" {
  description = "ALB DNS name (internal only)"
  value       = aws_lb.main.dns_name
}

output "vpc_endpoint_id" {
  description = "VPC Endpoint ID for API Gateway"
  value       = aws_vpc_endpoint.api_gateway.id
}

output "vpc_endpoint_dns_names" {
  description = "VPC Endpoint DNS names for API Gateway"
  value       = aws_vpc_endpoint.api_gateway.dns_entry[*].dns_name
}
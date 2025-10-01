# Route 53 Resolver Endpoint for outbound queries
resource "aws_route53_resolver_endpoint" "outbound" {
  name      = "${var.project_name}-outbound-resolver"
  direction = "OUTBOUND"

  security_group_ids = [aws_security_group.resolver.id]

  dynamic "ip_address" {
    for_each = aws_subnet.private[*].id
    content {
      subnet_id = ip_address.value
    }
  }

  tags = {
    Name = "${var.project_name}-outbound-resolver"
  }
}

# Security Group for Resolver
resource "aws_security_group" "resolver" {
  name_prefix = "${var.project_name}-resolver"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 53
    to_port     = 53
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.main.cidr_block]
  }

  ingress {
    from_port   = 53
    to_port     = 53
    protocol    = "udp"
    cidr_blocks = [aws_vpc.main.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-resolver-sg"
  }
}

# Route 53 Resolver Rule to forward specific API Gateway subdomain to external DNS
resource "aws_route53_resolver_rule" "api_gateway_external" {
  domain_name          = "${aws_apigatewayv2_api.main.id}.execute-api.${var.aws_region}.amazonaws.com"
  name                 = "${var.project_name}-api-gateway-external"
  rule_type            = "FORWARD"
  resolver_endpoint_id = aws_route53_resolver_endpoint.outbound.id

  target_ip {
    ip   = "8.8.8.8"
    port = 53
  }

  target_ip {
    ip   = "1.1.1.1"
    port = 53
  }

  tags = {
    Name = "${var.project_name}-api-gateway-external-rule"
  }
}

# Associate resolver rule with VPC
resource "aws_route53_resolver_rule_association" "api_gateway_external" {
  resolver_rule_id = aws_route53_resolver_rule.api_gateway_external.id
  vpc_id           = aws_vpc.main.id
}

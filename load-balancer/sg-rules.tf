# Security Group rules for load balancer

resource "aws_vpc_security_group_ingress_rule" "lb_http_from_internet" {
  security_group_id = data.terraform_remote_state.security-groups.outputs.lb_security_group_id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  description       = "Allow HTTP inbound from internet"
}

resource "aws_vpc_security_group_ingress_rule" "lb_https_from_internet" {
  security_group_id = data.terraform_remote_state.security-groups.outputs.lb_security_group_id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "Allow HTTPS inbound from internet"
}

resource "aws_vpc_security_group_egress_rule" "lb_to_ecs" {
  security_group_id            = data.terraform_remote_state.security-groups.outputs.lb_security_group_id
  referenced_security_group_id = data.terraform_remote_state.security-groups.outputs.ecs_security_group_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Allow outbound to ECS tasks"
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_lb" {
  security_group_id            = data.terraform_remote_state.security-groups.outputs.ecs_security_group_id
  referenced_security_group_id = data.terraform_remote_state.security-groups.outputs.lb_security_group_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Allow HTTP inbound from load balancer security group"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_internet_https" {
  security_group_id = data.terraform_remote_state.security-groups.outputs.ecs_security_group_id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "Allow outbound HTTPS to internet"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_database" {
  security_group_id            = data.terraform_remote_state.security-groups.outputs.ecs_security_group_id
  referenced_security_group_id = data.terraform_remote_state.security-groups.outputs.database_security_group_id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
  description                  = "Allow outbound traffic to database security group on Postgres port"
}

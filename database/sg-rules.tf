resource "aws_vpc_security_group_ingress_rule" "database_from_ecs" {
  security_group_id            = data.terraform_remote_state.security-groups.outputs.database_security_group_id
  referenced_security_group_id = data.terraform_remote_state.security-groups.outputs.ecs_security_group_id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
  description                  = "Allow inbound Postgres traffic from ECS security group"
}

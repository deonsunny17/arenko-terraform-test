output "lb_security_group_id" {
  description = "ID of the load balancer security group"
  value       = aws_security_group.lb.id
}

output "ecs_security_group_id" {
  description = "ID of the ECS service security group"
  value       = aws_security_group.ecs-sgrp.id
}

output "database_security_group_id" {
  description = "ID of the database security group"
  value       = aws_security_group.database-sgrp.id
}

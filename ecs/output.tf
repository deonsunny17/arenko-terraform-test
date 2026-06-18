output "cluster" {
  description = "ECS cluster attributes"
  value = {
    id   = aws_ecs_cluster.nginx_cluster.id
    name = aws_ecs_cluster.nginx_cluster.name
    arn  = aws_ecs_cluster.nginx_cluster.arn
  }
}

output "service" {
  description = "ECS service attributes"
  value = {
    id   = aws_ecs_service.nginx_service.id
    name = aws_ecs_service.nginx_service.name
  }
}

output "task_definition" {
  description = "ECS task definition attributes"
  value = {
    arn    = aws_ecs_task_definition.nginx_task.arn
    family = aws_ecs_task_definition.nginx_task.family
  }
}

output "iam_roles" {
  description = "IAM role ARNs for ECS task and execution"
  value = {
    task_role_arn      = aws_iam_role.ecs_task_role.arn
    execution_role_arn = aws_iam_role.ecs_execution_role.arn
  }
}

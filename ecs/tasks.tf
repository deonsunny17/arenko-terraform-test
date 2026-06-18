resource "aws_ecs_task_definition" "nginx_task" {
  family                   = "nginx-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]

  cpu                = "256"
  memory             = "512"
  task_role_arn      = aws_iam_role.ecs_task_role.arn
  execution_role_arn = aws_iam_role.ecs_execution_role.arn #corrected role reference

  container_definitions = jsonencode([{
    name  = "nginx-container"
    image = "nginx:1.31.2-alpine" #Pinned version for stability
    portMappings = [{
      containerPort = 80,
      hostPort      = 80,
    }]
    # Enable logging to CloudWatch for debugging and monitoring
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        "awslogs-group"         = "/ecs/${var.environment}/${var.service}"
        "awslogs-region"        = var.aws_region
        "awslogs-stream-prefix" = "nginx"
      }
    }
  }])


}

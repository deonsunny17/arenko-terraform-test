resource "aws_ecs_service" "nginx_service" {
  name            = "${var.environment}-${var.service}"
  cluster         = aws_ecs_cluster.nginx_cluster.id
  task_definition = aws_ecs_task_definition.nginx_task.arn

  launch_type      = "FARGATE"
  platform_version = "1.4.0" #Pinned version for stability

  #For high avaialability
  desired_count                      = var.capacity.desired
  deployment_minimum_healthy_percent = 50
  deployment_maximum_percent         = 200

  # required for production to rollback to previous version if deployment fails.
  deployment_circuit_breaker {
    enable   = var.enable_circuit_breaker
    rollback = true
  }
  health_check_grace_period_seconds = 60 # to allow containers to start before health check

  network_configuration {
    subnets = [
      data.terraform_remote_state.networking.outputs.subnets["web-1"],
      data.terraform_remote_state.networking.outputs.subnets["web-2"]
    ] #Added multiple subnets to support high availability
    security_groups  = [data.terraform_remote_state.security-groups.outputs.ecs_security_group_id]
    assign_public_ip = false
  }


  load_balancer {
    target_group_arn = data.terraform_remote_state.load_balancer.outputs.target_group_arn
    container_name   = "nginx-container"
    container_port   = 80 #Corrected container port to match the task definition
  }

  depends_on = [aws_ecs_task_definition.nginx_task]

  lifecycle {
    ignore_changes = [desired_count] # Allow auto-scaling to manage this
  }
}

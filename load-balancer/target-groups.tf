resource "aws_lb_target_group" "nginx_target_group" {
  name        = "nginx-target-group"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id
  target_type = "ip" # Required for ECS Fargate

  # health_check {
  #   path = "/"
  # }

  # Improved Health Check Configuration
  health_check {
    enabled             = true
    path                = "/health" # Use dedicated health endpoint
    protocol            = "HTTP"
    port                = "traffic-port"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 20
    matcher             = "200-299" # Accept any 2xx response
  }

}

# Target group attachment is not needed when using ECS service with load balancer, as ECS service automatically registers \
# and deregisters tasks with the target group.

# resource "aws_lb_target_group_attachment" "nginx_target_group_attachment" {
#   target_group_arn = aws_lb_target_group.nginx_target_group.arn
#   target_id        = aws_ecs_service.nginx_service.name

# }

resource "aws_ecs_cluster" "nginx_cluster" {
  name = "${var.environment}-cluster"
  # Enable container insights for monitoring and logging
  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}





resource "aws_lb" "nginx_alb" {
  name               = "nginx-alb"
  internal           = false
  load_balancer_type = "application"
  subnets = [
    data.terraform_remote_state.networking.outputs.subnets["public-1"],
  data.terraform_remote_state.networking.outputs.subnets["public-2"]]

  security_groups = [data.terraform_remote_state.security-groups.outputs.lb_security_group_id] # Changed to dedicated security group for the load balancer

  enable_deletion_protection = true # Delete protection enabled for safety

  enable_http2                     = true
  enable_cross_zone_load_balancing = true

  # Enable access logs for auditing and monitoring
  access_logs {
    bucket  = "${var.environment}-logging-bucket"
    prefix  = "alb"
    enabled = true
  }

  tags = {
    Name = "${var.environment}-alb"
  }
}




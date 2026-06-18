output "lb_security_group_id" {
  description = "ID of the load balancer security group"
  value       = aws_security_group.lb.id
}

output "lb" {
  description = "Application load balancer attributes"
  value = {
    arn      = aws_lb.nginx_alb.arn
    dns_name = aws_lb.nginx_alb.dns_name
    zone_id  = aws_lb.nginx_alb.zone_id
  }
}

output "target_group_arn" {
  description = "ARN of the load balancer target group"
  value       = aws_lb_target_group.nginx_target_group.arn
}

output "listener_arn" {
  description = "ARN of the HTTP listener"
  value       = aws_lb_listener.nginx_listener.arn
}

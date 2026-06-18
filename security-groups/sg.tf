
# Security group for the load balancer
resource "aws_security_group" "lb" {
  name        = "lb-sg"
  description = "Security group for the load balancer"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id
}

# Security group for the ECS service
resource "aws_security_group" "ecs-sgrp" {
  name        = "sgrp-web-server"
  description = "Security group for the ECS service"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id
}

# Security group for the database
resource "aws_security_group" "database-sgrp" {
  name        = "sgrp-database"
  description = "Security group for the database"
  vpc_id      = data.terraform_remote_state.networking.outputs.vpc_id

}


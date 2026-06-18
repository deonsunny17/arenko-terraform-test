
variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "eu-west-1"

}

variable "enable_circuit_breaker" {
  description = "Flag to enable circuit breaker"
  type        = bool
  default     = false
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "test"
}

variable "service" {
  description = "Service name"
  type        = string
}

variable "capacity" {
  description = "The minimum and maximum capacity for the ECS service."
  type = object({
    min     = number
    max     = number
    desired = number
  })
}

variable "tfstate_bucket" {
  description = "The name of the S3 bucket where the Terraform state file is stored."
  type        = string
}

variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "eu-west-1"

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

variable "tfstate_bucket" {
  description = "The name of the S3 bucket where the Terraform state file is stored."
  type        = string
}
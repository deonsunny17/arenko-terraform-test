data "terraform_remote_state" "networking" {
  backend = "s3"
  config = {
    bucket = var.tfstate_bucket
    key    = "${var.environment}/networking/networking.tfstate"
    region = var.aws_region
  }

}
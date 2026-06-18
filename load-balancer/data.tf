
data "terraform_remote_state" "networking" {
  backend = "s3"
  config = {
    bucket = var.tfstate_bucket
    key    = "${var.environment}/networking/networking.tfstate"
    region = var.aws_region
  }

}

data "terraform_remote_state" "security-groups" {
  backend = "s3"
  config = {
    bucket = var.tfstate_bucket
    key    = "${var.environment}/security-groups/sg.tfstate"
    region = var.aws_region
  }

}

data "aws_acm_certificate" "certificate" {
  domain   = "tf.example.com"
  statuses = ["ISSUED"]
}
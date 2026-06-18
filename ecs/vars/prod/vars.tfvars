environment    = "prod"
service        = "nginx"
tfstate_bucket = "tfstate-bucket-prod"
capacity = {
  desired = 6
  min     = 4
  max     = 10
}
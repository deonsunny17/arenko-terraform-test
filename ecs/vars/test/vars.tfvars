environment    = "test"
service        = "nginx"
tfstate_bucket = "tfstate-bucket-test"
capacity = {
  desired = 3
  min     = 2
  max     = 5
}
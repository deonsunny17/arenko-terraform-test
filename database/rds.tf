

resource "aws_db_instance" "rds" {

  db_name = "mydb"
  #storage
  allocated_storage     = 100
  max_allocated_storage = 250
  storage_type          = "gp3"
  storage_encrypted     = true #Enable encryption for the RDS instance
  kms_key_id            = aws_kms_key.rds.arn

  parameter_group_name = aws_db_parameter_group.postgres.name
  engine               = "postgres"
  engine_version       = "13.23"
  instance_class       = "db.t3.medium"
  # HA
  multi_az             = true
  db_subnet_group_name = aws_db_subnet_group.subnet_group.id

  # Credentials from AWS secrets manager
  username = local.db_credentials["username"]
  password = local.db_credentials["password"]


  # Logging and monitoring
  enabled_cloudwatch_logs_exports       = ["postgresql", "upgrade"]
  performance_insights_enabled          = true
  performance_insights_retention_period = 7
  monitoring_interval                   = 60

  # Backup
  backup_retention_period   = 7
  backup_window             = "02:00-03:00"
  maintenance_window        = "sun:03:00-sun:04:00" # Set maintenance window to Sunday 3-4 AM UTC 
  skip_final_snapshot       = false
  final_snapshot_identifier = "${var.environment}-mydb-final-snapshot-${formatdate("YYYY-MM-DD-hhmm", timestamp())}"

  # Maintenance
  auto_minor_version_upgrade  = true
  allow_major_version_upgrade = false
  apply_immediately           = false # Apply changes during maintenance window

  # Security 
  vpc_security_group_ids = [data.terraform_remote_state.security-groups.outputs.database_security_group_id]
  deletion_protection    = true
  publicly_accessible    = false


}

resource "aws_db_instance" "rds_replica" {
  replicate_source_db = aws_db_instance.rds.identifier

  instance_class = "db.t3.medium"

  # Storage
  storage_encrypted = true
  kms_key_id        = aws_kms_key.rds.arn

  # Logging and monitoring
  enabled_cloudwatch_logs_exports       = ["postgresql", "upgrade"]
  performance_insights_enabled          = true
  performance_insights_retention_period = 7

  # Maintenance
  auto_minor_version_upgrade  = true
  allow_major_version_upgrade = false
  apply_immediately           = false
  maintenance_window          = "sun:04:00-sun:05:00" # Different maintenance window for the read replica

  # Backup - No backup needed for read replica, so set to 0
  backup_retention_period = 0
  skip_final_snapshot     = false

  # Security
  vpc_security_group_ids = [data.terraform_remote_state.security-groups.outputs.database_security_group_id]
  deletion_protection    = true
  publicly_accessible    = false
}




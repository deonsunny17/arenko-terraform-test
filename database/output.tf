output "rds" {
  description = "Primary RDS instance attributes"
  value = {
    id       = aws_db_instance.rds.id
    arn      = aws_db_instance.rds.arn
    endpoint = aws_db_instance.rds.endpoint
    address  = aws_db_instance.rds.address
  }
}

output "rds_replica" {
  description = "RDS read replica attributes"
  value = {
    id       = aws_db_instance.rds_replica.id
    arn      = aws_db_instance.rds_replica.arn
    endpoint = aws_db_instance.rds_replica.endpoint
    address  = aws_db_instance.rds_replica.address
  }
}

output "rds_kms" {
  description = "KMS key attributes for RDS encryption"
  value = {
    key_id  = aws_kms_key.rds.key_id
    key_arn = aws_kms_key.rds.arn
    alias   = aws_kms_alias.rds.name
  }
}

output "ssm_parameters" {
  description = "SSM parameter names for database credentials"
  value = {
    username = aws_ssm_parameter.db_username.name
    password = aws_ssm_parameter.db_password.name
  }
}

output "subnet_group_id" {
  description = "ID of the DB subnet group"
  value       = aws_db_subnet_group.subnet_group.id
}

output "parameter_group_id" {
  description = "ID of the DB parameter group"
  value       = aws_db_parameter_group.postgres.id
}


resource "aws_db_parameter_group" "postgres" {
  name   = "${var.environment}-${var.service}-postgres-params"
  family = "postgres13"

  # logs connections and disconnections for auditing purposes
  parameter {
    name  = "log_connections"
    value = "1"
  }

  parameter {
    name  = "log_disconnections"
    value = "1"
  }
  # logs all statements that take longer than 1 second to execute for performance monitoring
  parameter {
    name  = "log_min_duration_statement"
    value = "1000" # milliseconds
  }
  # Enforce SSL connections to the database for security
  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }
}
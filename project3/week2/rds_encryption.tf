resource "aws_db_subnet_group" "encrypted_lab" {
  count      = var.enable_encrypted_rds ? 1 : 0
  name       = "${var.project_name}-${var.environment}-db-subnets"
  subnet_ids = var.db_subnet_ids
  tags       = var.common_tags
}

resource "aws_db_instance" "encrypted_lab" {
  count                   = var.enable_encrypted_rds ? 1 : 0
  identifier              = "${var.project_name}-${var.environment}-encrypted-db"
  engine                  = "mysql"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_encrypted       = true
  kms_key_id              = var.enable_kms ? aws_kms_key.data[0].arn : null
  db_name                 = "dataprotection"
  username                = "dbadmin"
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.encrypted_lab[0].name
  skip_final_snapshot     = true
  deletion_protection     = false
  publicly_accessible     = false
  vpc_security_group_ids  = [aws_security_group.database[0].id]
  backup_retention_period = 1
  tags                    = var.common_tags

  lifecycle {
    precondition {
      condition     = length(var.db_subnet_ids) >= 2 && var.db_password != null
      error_message = "Set at least two db_subnet_ids and db_password before enabling encrypted RDS."
    }
  }
}

resource "aws_security_group" "database" {
  count       = var.enable_encrypted_rds ? 1 : 0
  name        = "${var.project_name}-${var.environment}-db-sg"
  description = "MySQL from the Project 2 application tier only"
  vpc_id      = var.db_vpc_id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [var.db_client_security_group_id]
  }

  tags = var.common_tags
}

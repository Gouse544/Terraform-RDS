# Security group for RDS
resource "aws_security_group" "rds_sg" {
  name        = var.sg_name
  description = var.sg_description
  vpc_id      = var.vpc_id

  ingress {
    from_port   = var.db_port
    to_port     = var.db_port
    protocol    = var.sg_protocol
    cidr_blocks = var.sg_ingress_cidr
  }

  egress {
    from_port   = var.sg_egress_from_port
    to_port     = var.sg_egress_to_port
    protocol    = var.sg_egress_protocol
    cidr_blocks = var.sg_egress_cidr
  }

  tags = {
    Name = var.sg_name
  }
}

# Subnet group for RDS
resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = var.db_subnet_group_name
  subnet_ids = var.subnet_ids

  tags = {
    Name = var.db_subnet_group_name
  }
}

# RDS instance
resource "aws_db_instance" "default" {
  allocated_storage = var.allocated_storage
  engine            = var.db_engine
  engine_version    = var.db_engine_version
  instance_class    = var.db_instance_class

db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  parameter_group_name   = "default.${var.db_engine}${var.db_engine_pggroup}"
  db_subnet_group_name   = aws_db_subnet_group.rds_subnet_group.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  backup_retention_period = var.db_backup_retention_period
  backup_window           = var.db_backup_window
  maintenance_window      = var.db_maintenance_window

  skip_final_snapshot = var.skip_final_snapshot

  tags = {
    Name = var.rds_instance_name
  }
}

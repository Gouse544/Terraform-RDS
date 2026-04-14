region = "ap-south-1"

#  Security Group 
sg_name         = "rds_security_group"
sg_description  = "Security group for RDS instance"
sg_protocol     = "tcp"
sg_ingress_cidr = ["0.0.0.0/0"]

sg_egress_from_port = 0
sg_egress_to_port   = 0
sg_egress_protocol  = "-1"
sg_egress_cidr      = ["0.0.0.0/0"]

db_port = 5432

# Networking 
vpc_id     = "vpc-07b94dba1b9fefcbf"
subnet_ids = ["subnet-0a623db77fce43b98", "subnet-0e2f114f5a36b4c9d"]

# RDS 
db_instance_class = "db.t3.micro"
db_name           = "mydatabase"
db_engine         = "postgres"
db_engine_version = "15"

db_engine_pggroup = "15"

db_username = "reyaz"
db_password = "Root123456"

allocated_storage = 20

db_backup_retention_period = 1
db_backup_window           = "03:00-04:00"
db_maintenance_window      = "sun:05:00-sun:06:00"

skip_final_snapshot = true

db_subnet_group_name = "rds_subnet_group"
rds_instance_name    = "terraform-rds-instance"

variable "db_engine" {
  type = string
}
variable "db_engine_version" {
  type = string
}
variable "db_engine_pggroup" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "allocated_storage" {
  type = number
}

variable "db_backup_retention_period" {
  type = number
}
variable "db_backup_window" {
  type = string
}
variable "db_maintenance_window" {
  type = string
}

variable "skip_final_snapshot" {
  type = bool
}

variable "db_subnet_group_name" {
  type = string
}
variable "rds_instance_name" {
  type = string
}
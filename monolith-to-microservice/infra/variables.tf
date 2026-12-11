variable "db_username" {
  description = "Master username for the PostgreSQL database"
  type        = string
  default     = "postgres"
  sensitive   = true
}

variable "db_name" {
  description = "Name of the PostgreSQL database"
  type        = string
  default     = "postgres"
  sensitive   = true
}

variable "db_password" {
  description = "Master password for the PostgreSQL database"
  type        = string
  default     = "mypassword"
  sensitive   = true
}

variable "bucket_name" {
  description = "Name of the S3 bucket for pictures"
  type        = string
  default     = "pictures-20261211"
}

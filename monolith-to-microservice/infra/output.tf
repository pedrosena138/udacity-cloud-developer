output "postgres_endpoint" {
  description = "PostgreSQL RDS endpoint"
  value       = aws_db_instance.postgres.address
}

output "pictures_bucket_name" {
  description = "S3 bucket name for pictures"
  value       = aws_s3_bucket.pictures.bucket
}

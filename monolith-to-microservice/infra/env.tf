data "aws_region" "current" {}

resource "local_sensitive_file" "environment" {
  filename        = "${path.module}/../.env"
  file_permission = "0600"

  content = <<-EOT
POSTGRES_USERNAME=${var.db_username}
POSTGRES_PASSWORD=${var.db_password}
POSTGRES_HOST=${aws_db_instance.postgres.address}
POSTGRES_DB=${var.db_name}
POSTGRES_CA_PATH=/home/pmfsl/projects/udacity-cloud-developer/monolith-to-microservice/global-bundle.pem
AWS_BUCKET=${aws_s3_bucket.pictures.bucket}
AWS_REGION=${data.aws_region.current.region}
AWS_PROFILE=default
JWT_SECRET=testing
URL=http://localhost:8100
EOT

  provisioner "local-exec" {
    command = "bash ${path.module}/../set_env.sh"
    when    = create
  }
}

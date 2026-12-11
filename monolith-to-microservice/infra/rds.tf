data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "postgres" {
  depends_on  = [data.aws_vpc.default]
  name_prefix = "udagram-postgres-"
  description = "Allow PostgreSQL access from the internet"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "PostgreSQL from anywhere"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "udagram-postgres"
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "udagram-postgres"

  engine         = "postgres"
  engine_version = "15"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_type      = "gp2"
  storage_encrypted = true

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = 5432

  publicly_accessible    = true
  vpc_security_group_ids = [aws_security_group.postgres.id]

  backup_retention_period = 0
  multi_az                = false
  skip_final_snapshot     = true
  deletion_protection     = false

  tags = {
    Name = "udagram-postgres"
  }
}

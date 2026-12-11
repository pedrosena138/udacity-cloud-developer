resource "aws_s3_bucket" "pictures" {
  bucket = var.bucket_name

  force_destroy = true
}

resource "aws_s3_bucket_policy" "pictures" {
  depends_on = [aws_s3_bucket.pictures]
  bucket     = aws_s3_bucket.pictures.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid       = "AddPerm"
        Effect    = "Allow"
        Principal = "*"
        Action    = ["s3:*"]
        Resource  = ["${aws_s3_bucket.pictures.arn}"]
      }
    ]
  })
}

resource "aws_s3_bucket_cors_configuration" "pictures" {
  depends_on = [aws_s3_bucket.pictures]
  bucket     = aws_s3_bucket.pictures.id

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET", "PUT"]
    allowed_origins = ["*"]
    expose_headers  = ["ETag"]
    max_age_seconds = 3000
  }
}

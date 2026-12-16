resource "aws_s3_bucket" "assignment_bucket" {
  bucket = "ttbr-672-17-security-demo-bucket"
}

resource "aws_s3_bucket_public_access_block" "assignment_bucket_access" {
  bucket = aws_s3_bucket.assignment_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "assignment_bucket_encryption" {
  bucket = aws_s3_bucket.assignment_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

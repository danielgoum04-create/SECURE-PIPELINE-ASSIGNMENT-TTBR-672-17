
resource "aws_s3_bucket" "assignment_bucket" {
  bucket = "ttbr-672-17-security-demo-bucket"
}

resource "aws_s3_bucket_public_access_block" "assignment_bucket_access" {
  bucket = aws_s3_bucket.assignment_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

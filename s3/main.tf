# Create an S3 bucket using the specified bucket name (used to store objects such as files and data)
resource "aws_s3_bucket" "s3_bucket" {
  bucket = var.s3_bucket_name
}

# Configure S3 bucket ownership controls to prefer the bucket owner as the object owner (used to simplify object ownership management)
resource "aws_s3_bucket_ownership_controls" "s3_bucket_ownership_controls" {
  bucket = aws_s3_bucket.s3_bucket.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# Set the S3 bucket ACL to private (used to allow access only to the bucket owner and authorized users)
resource "aws_s3_bucket_acl" "s3_bucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.s3_bucket_ownership_controls]
  bucket     = aws_s3_bucket.s3_bucket.id
  acl        = "private"
}


# Enable versioning for the S3 bucket (used to keep multiple versions of objects and protect against accidental deletion or overwriting)
resource "aws_s3_bucket_versioning" "s3_bucket_versioning" {
  bucket = aws_s3_bucket.s3_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Enable default server-side encryption (AES-256 algorithm, where AWS manages the encryption keys)
resource "aws_s3_bucket_server_side_encryption_configuration" "s3_bucket_sse_aes" {
  bucket = aws_s3_bucket.s3_bucket.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
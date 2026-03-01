data "aws_caller_identity" "current" {}

# ------------------------------------------------------------------------------
# Create an S3 bucket with a name composed of name prefix and bucket_name variable
# ------------------------------------------------------------------------------
resource "aws_s3_bucket" "this" {
  bucket = "${var.name}-${var.bucket_name}"

  tags = var.tags

}

resource "aws_s3_bucket_public_access_block" "this" {

  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# ------------------------------------------------------------------------------
# Enable versioning on the S3 bucket
# ------------------------------------------------------------------------------
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_policy" "this" {

  bucket = aws_s3_bucket.this.id
  policy = templatefile("${path.module}/templates/${var.policy_name}", { bucket_name = "${var.name}-${var.bucket_name}", account_id = "${data.aws_caller_identity.current.account_id}" })
}

resource "aws_s3_bucket_logging" "this" {
  bucket = aws_s3_bucket.this.id

  target_bucket = var.access_logs_bucket_id
  target_prefix = "log/"

  target_object_key_format {
    partitioned_prefix {
      partition_date_source = "EventTime"
    }
  }
}

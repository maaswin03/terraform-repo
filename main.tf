# Create a aws S3 Bucket
resource "aws_s3_bucket" "s3-bucket" {
  bucket = "${var.aws_s3_bucket_name}-${var.environment}"
}
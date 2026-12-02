output "aws_s3_bucket_name" {
  description = "Name of the S3 Bucket"
  value       = aws_s3_bucket.s3-bucket.bucket_domain_name
}

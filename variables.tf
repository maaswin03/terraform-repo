variable "aws_s3_bucket_name" {
  type        = string
  description = "Name of the S3 Bucket"

  validation {
    condition     = length(var.aws_s3_bucket_name) > 0
    error_message = "Please enter a valid resource group name"
  }
}



variable "aws_s3_bucket_name" {
  type        = string
  description = "Name of the S3 Bucket"

  validation {
    condition     = length(var.aws_s3_bucket_name) > 0
    error_message = "Please enter a valid resource group name"
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment"
  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "environment must be dev, stage or prod."
  }
}
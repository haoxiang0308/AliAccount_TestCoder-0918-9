terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

variable "bucket_name" {
  description = "Name of the S3 bucket to create"
  type        = string
  default     = "my-example-s3-bucket"
}

variable "aws_region" {
  description = "AWS region where the bucket will be created"
  type        = string
  default     = "us-east-1"
}

resource "aws_s3_bucket" "example_bucket" {
  bucket = var.bucket_name
}

resource "aws_s3_bucket_versioning" "example_bucket_versioning" {
  bucket = aws_s3_bucket.example_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_id" {
  value       = aws_s3_bucket.example_bucket.id
  description = "The ID of the created S3 bucket"
}

output "bucket_arn" {
  value       = aws_s3_bucket.example_bucket.arn
  description = "The ARN of the created S3 bucket"
}
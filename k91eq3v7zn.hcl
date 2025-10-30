# Randomly named HCL configuration for cloud resources

# Define an AWS S3 bucket
resource "aws_s3_bucket" "example_bucket" {
  bucket = "my-example-bucket-${random_string.suffix.result}"

  tags = {
    Name        = "Example bucket"
    Environment = "Development"
  }
}

# Define a random string for unique naming
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# Define an AWS DynamoDB table
resource "aws_dynamodb_table" "example_table" {
  name           = "example-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "Example DynamoDB Table"
    Environment = "Development"
  }
}

# Define an AWS Lambda function
resource "aws_lambda_function" "example_lambda" {
  filename         = "lambda_function_payload.zip"
  function_name    = "example_lambda_function"
  role            = aws_iam_role.lambda_role.arn
  handler         = "index.test"
  runtime         = "python3.9"

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.example_table.name
    }
  }
}

# Define an IAM role for the Lambda function
resource "aws_iam_role" "lambda_role" {
  name = "example_lambda_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# Variable definition
variable "environment" {
  description = "The environment name"
  type        = string
  default     = "dev"
}

# Output values
output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.example_bucket.bucket
}

output "table_name" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.example_table.name
}

output "lambda_arn" {
  description = "ARN of the Lambda function"
  value       = aws_lambda_function.example_lambda.arn
}
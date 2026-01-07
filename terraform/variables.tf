variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "local"
}

variable "localstack_endpoint" {
  description = "LocalStack base endpoint"
  type        = string
  default     = "http://localhost:4566"
}

variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
  default     = "my-local-bucket"
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name"
  type        = string
  default     = "Users"
}

output "bucket_name" {
  value = aws_s3_bucket.example.bucket
}

output "dynamodb_table" {
  value = aws_dynamodb_table.users.name
}

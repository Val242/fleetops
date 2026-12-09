output "bucket_name" {
  description = "Name of the S3 bucket used for Kops cluster state."
  value       = aws_s3_bucket.kops_state.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket used for Kops cluster state."
  value       = aws_s3_bucket.kops_state.arn
}

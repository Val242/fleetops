output "role_arn" {
  description = "ARN of the Kops management IAM role."
  value       = aws_iam_role.kops_management.arn
}

output "instance_profile_name" {
  description = "Name of the instance profile attached to the Kops management EC2 instance."
  value       = aws_iam_instance_profile.kops_management.name
}

output "jenkins_instance_id" {
  description = "ID of the Jenkins EC2 instance."
  value       = module.jenkins.instance_id
}

output "jenkins_public_ip" {
  description = "Public IPv4 address of the Jenkins EC2 instance."
  value       = module.jenkins.public_ip
}

output "jenkins_security_group_id" {
  description = "Security group ID attached to the Jenkins server."
  value       = module.security.jenkins_server_security_group_id
}

output "kops_instance_id" {
  description = "ID of the Kops admin EC2 instance."
  value       = module.kops.kops_server_instance_id
}

output "kops_public_ip" {
  description = "Public IPv4 address of the Kops admin EC2 instance."
  value       = module.kops.kops_server_public_ip
}

output "kops_security_group_id" {
  description = "Security group ID attached to the Kops admin server."
  value       = module.kops.kops_server_security_group_id
}

output "kops_management_role_arn" {
  description = "IAM role ARN attached to the Kops admin server."
  value       = module.kops_iam.role_arn
}
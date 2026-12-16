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

output "sonar_instance_id" {
  description = "ID of the FleetOps SonarQube server."
  value       = module.sonar.instance_id
}

output "sonar_public_ip" {
  description = "Public IPv4 address of the FleetOps SonarQube server."
  value       = module.sonar.public_ip
}

output "sonar_security_group_id" {
  description = "Security group ID attached to the FleetOps SonarQube server."
  value       = module.security.sonar_server_security_group_id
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

output "kops_state_bucket_name" {
  description = "S3 bucket name used to store Kops cluster state."
  value       = module.kops_s3.bucket_name
}

output "kops_state_store" {
  description = "S3 URI used as the Kops state store."
  value       = "s3://${module.kops_s3.bucket_name}"
}

output "kops_dns_zone_id" {
  description = "ID of the private Route 53 hosted zone for the Kops cluster."
  value       = module.kops_route53.zone_id
}

output "kops_dns_zone_name" {
  description = "DNS name of the private Route 53 hosted zone for the Kops cluster."
  value       = module.kops_route53.zone_name
}
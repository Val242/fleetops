output "jenkins_server_security_group_id" {
  description = "Security group ID to pass to the Jenkins server module."
  value       = aws_security_group.jenkins.id
}

output "sonar_server_security_group_id" {
  description = "Security group ID to pass to the SonarQube server module."
  value       = aws_security_group.sonar.id
}

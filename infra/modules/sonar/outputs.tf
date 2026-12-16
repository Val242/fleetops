output "instance_id" {
  description = "ID of the FleetOps SonarQube EC2 instance."
  value       = aws_instance.sonar_server.id
}

output "public_ip" {
  description = "Public IPv4 address of the FleetOps SonarQube EC2 instance."
  value       = aws_instance.sonar_server.public_ip
}
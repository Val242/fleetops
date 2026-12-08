output "instance_id" {
  description = "ID of the Jenkins EC2 instance."
  value       = aws_instance.jenkins-server.id
}

output "public_ip" {
  description = "Public IPv4 address of the Jenkins EC2 instance."
  value       = aws_instance.jenkins-server.public_ip
}
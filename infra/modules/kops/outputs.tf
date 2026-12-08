output "kops_server_instance_id" {
  description = "ID of the Kops server EC2 instance."
  value       = aws_instance.kops-server.id
}

output "kops_server_public_ip" {
  description = "Public IPv4 address of the Kops server."
  value       = aws_instance.kops-server.public_ip
}

output "kops_server_security_group_id" {
  description = "Security group ID attached to the Kops server."
  value       = aws_security_group.kops_server.id
}

output "kops_key_pair_name" {
  description = "Name of the shared EC2 key pair used by the Kops server."
  value       = var.key_name
}

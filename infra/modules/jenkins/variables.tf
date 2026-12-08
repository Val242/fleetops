variable "ami_id" {
  description = "AMI ID for the server."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the server."
  type        = string
}

variable "jenkins_server_security_group_id" {
  description = "Security group ID for the Jenkins server."
  type        = string
}

variable "instance_name" {
  description = "Name tag for the server."
  type        = string
}

variable "environment" {
  description = "Environment tag applied to the EC2 key pair."
  type        = string
}

variable "key_name" {
  description = "Name of the shared EC2 key pair."
  type        = string
}
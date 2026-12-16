variable "region" {
  description = "AWS region for the infrastructure and Kops-managed cluster."
  type        = string
  default     = "us-east-1"
}

variable "ubuntu_ami_id" {
  description = "Ubuntu AMI ID available in the selected AWS region."
  type        = string
}

variable "my_ip" {
  description = "Administrator public IPv4 address in CIDR notation, for example 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.my_ip)) && can(regex("/32$", var.my_ip))
    error_message = "my_ip must be a single IPv4 address with a /32 mask."
  }
}

variable "environment" {
  description = "Environment name used for resource tags."
  type        = string
  default     = "dev"
}

variable "app_public_key_path" {
  description = "SSH public key file path relative to the infra directory."
  type        = string
  default     = "fleetops-key.pub"
}

variable "key_name" {
  description = "Shared AWS EC2 key pair name for Jenkins and Kops."
  type        = string
  default     = "fleetops-key"
}

variable "jenkins_instance_type" {
  description = "EC2 instance type for Jenkins."
  type        = string
  default     = "c7i-flex.large"
}

variable "jenkins_instance_name" {
  description = "Name tag for the Jenkins EC2 instance."
  type        = string
  default     = "jenkins-server"
}

variable "sonar_instance_type" {
  description = "EC2 instance type for the SonarQube server."
  type        = string
  default     = "c7i-flex.large"
}

variable "kops_instance_type" {
  description = "EC2 instance type for the Kops admin server."
  type        = string
  default     = "c7i-flex.large"
}

variable "kops_instance_name" {
  description = "Name tag for the Kops admin EC2 instance."
  type        = string
  default     = "kops-server"
}

variable "kops_state_bucket_prefix" {
  description = "Prefix for S3 bucket names the Kops management role can access."
  type        = string
  default     = "fleetops-kops-"
}

variable "kops_state_bucket_name" {
  description = "Project-specific base name for the Kops state bucket."
  type        = string
  default     = "fleetops-kops-state"
}

variable "kops_dns_zone_name" {
  description = "Private Route 53 DNS zone used by the Kops lab cluster."
  type        = string
  default     = "cluster.k8s.local"
}

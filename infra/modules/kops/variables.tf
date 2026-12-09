variable "ami_id" {
  description = "AMI ID for the Kops server."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the Kops server."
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

variable "security_group_name" {
  description = "Name assigned to the Kops server security group."
  type        = string
  default     = "fleetops-kops-sg"
}

variable "instance_name" {
  description = "Name tag for the Kops server instance."
  type        = string
}

variable "environment" {
  description = "Environment tag applied to the Kops server key pair."
  type        = string
}

variable "key_name" {
  description = "Name of the shared EC2 key pair."
  type        = string
}

variable "iam_instance_profile" {
  description = "Instance profile containing the Kops management role."
  type        = string
}

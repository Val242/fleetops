variable "environment" {
  description = "Environment name used for resource tags."
  type        = string
}

variable "region" {
  description = "AWS region where Kops creates cluster resources."
  type        = string
}

variable "state_bucket_prefix" {
  description = "Prefix for S3 bucket names accessible to the Kops management role."
  type        = string
}

variable "route53_hosted_zone_arn" {
  description = "Optional Route 53 hosted-zone ARN allowed for DNS record management."
  type        = string
  default     = ""
}

variable "role_name" {
  description = "Name of the EC2 role used only by the Kops management instance."
  type        = string
  default     = "fleetops-kops-management"
}

variable "instance_profile_name" {
  description = "Name of the EC2 instance profile for the Kops management role."
  type        = string
  default     = "fleetops-kops-management"
}

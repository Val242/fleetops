variable "environment" {
  description = "Environment name used for resource tags."
  type        = string
}

variable "region" {
  description = "AWS region containing the default VPC associated with the private zone."
  type        = string
}

variable "zone_name" {
  description = "Private DNS zone name used by the FleetOps kOps lab cluster."
  type        = string
}

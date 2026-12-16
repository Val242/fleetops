variable "my_ip" {
  description = "Administrator public IPv4 address in CIDR notation, for example 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.my_ip)) && can(regex("/32$", var.my_ip))
    error_message = "my_ip must be a single IPv4 address with a /32 mask."
  }
}

variable "security_group_name" {
  description = "Name assigned to the Jenkins security group."
  type        = string
  default     = "fleetops-jenkins-sg"
}

variable "sonar_security_group_name" {
  description = "Name assigned to the FleetOps SonarQube security group."
  type        = string
  default     = "fleetops-sonar-sg"
}

variable "environment" {
  description = "Environment tag applied to the security group."
  type        = string
  default     = "dev"
}

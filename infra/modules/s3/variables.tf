variable "bucket_name" {
  description = "Project-specific base name used to create the globally unique Kops state bucket."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]*$", var.bucket_name))
    error_message = "bucket_name must contain only lowercase letters, numbers, periods, and hyphens."
  }
}

variable "environment" {
  description = "Environment name used for resource tags."
  type        = string
}

variable "region" {
  description = "AWS region in which to create the Kops state bucket."
  type        = string
}

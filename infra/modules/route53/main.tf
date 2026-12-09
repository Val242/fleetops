data "aws_vpc" "default" {
  default = true
}

resource "aws_route53_zone" "kops" {
  name    = var.zone_name
  comment = "Private DNS zone for the FleetOps kOps lab cluster."

  vpc {
    vpc_id     = data.aws_vpc.default.id
    vpc_region = var.region
  }

  tags = {
    Name        = var.zone_name
    Environment = var.environment
    Project     = "FleetOps"
    Purpose     = "kOps cluster DNS"
  }
}

output "zone_id" {
  description = "ID of the private Route 53 hosted zone."
  value       = aws_route53_zone.kops.zone_id
}

output "zone_arn" {
  description = "ARN of the private Route 53 hosted zone."
  value       = aws_route53_zone.kops.arn
}

output "zone_name" {
  description = "DNS name of the private Route 53 hosted zone."
  value       = aws_route53_zone.kops.name
}

output "cloudfront_url" {
  description = "Public CloudFront URL for the application."
  value       = "https://${aws_cloudfront_distribution.app.domain_name}"
}

output "ec2_public_dns" {
  description = "Public DNS name of the EC2 instance."
  value       = aws_instance.app.public_dns
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.app.public_ip
}

output "application_directory" {
  description = "Path on EC2 where the application files are stored."
  value       = "/opt/${local.name_prefix}"
}

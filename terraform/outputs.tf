output "web_url" {
  description = "URL to access the Flask application"
  value       = "http://${module.compute.public_ip}"
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "public_ip" {
  description = "Public IP address of the web server"
  value       = module.compute.public_ip
}

output "public_dns" {
  description = "Public DNS name of the web server"
  value       = module.compute.public_dns
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "security_group_id" {
  description = "Security group ID"
  value       = module.security.security_group_id
}

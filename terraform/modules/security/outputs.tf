output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.web.id
}

output "key_pair_name" {
  description = "Name of the key pair"
  value       = aws_key_pair.deployer.key_name
}

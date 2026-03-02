variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "ssh_user" {
  description = "SSH user for the instance"
  type        = string
  default     = "ubuntu"
}

variable "private_key_path" {
  description = "Path to private SSH key"
  type        = string
}

variable "app_source_path" {
  description = "Path to Flask application file"
  type        = string
}

variable "template_source_path" {
  description = "Path to HTML template file"
  type        = string
}

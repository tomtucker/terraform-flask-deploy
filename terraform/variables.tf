# AWS Configuration
variable "region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

# EC2 Configuration
variable "ami_id" {
  description = "AMI ID for EC2 instance (Ubuntu recommended)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# Networking Configuration
variable "vpc-cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_az" {
  description = "Availability zone for subnet"
  type        = string
}

# Security Configuration
variable "key_name" {
  description = "Name for SSH key pair"
  type        = string
}

variable "public_key" {
  description = "Public SSH key content for EC2 access"
  type        = string
}

variable "private_key_path" {
  description = "Path to private SSH key file"
  type        = string
  default     = "~/.ssh/id_rsa"
}

variable "sg-name" {
  description = "Name for security group"
  type        = string
}

# Application Configuration
variable "ssh_user" {
  description = "SSH user for EC2 instance"
  type        = string
  default     = "ubuntu"
}

variable "app_source_path" {
  description = "Path to Flask application file"
  type        = string
  default     = "../app/app.py"
}

variable "template_source_path" {
  description = "Path to HTML template file"
  type        = string
  default     = "../app/templates/index.html"
}


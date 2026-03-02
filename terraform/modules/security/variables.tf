variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security group will be created"
  type        = string
}

variable "sg_name" {
  description = "Name for the security group"
  type        = string
}

variable "key_name" {
  description = "Name for the SSH key pair"
  type        = string
}

variable "public_key" {
  description = "Public SSH key content"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}

variable "vpc_id" {
  description = "Existing AWS VPC"
  type        = string
}

variable "app_subnet_id" {
  description = "Application server subnet"
  type        = string
}

variable "monitor_subnet_id" {
  description = "Monitoring server subnet"
  type        = string
}

variable "app_ami" {
  description = "Application server AMI"
  type        = string
}

variable "monitor_ami" {
  description = "Monitoring server AMI"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair"
  type        = string
  default     = "puppet"
}

variable "app_security_group_id" {
  description = "Existing application security group"
  type        = string
}

variable "monitor_security_group_id" {
  description = "Existing monitoring security group"
  type        = string
}

variable "my_ip" {
  description = "Administrator public IP in CIDR format"
  type        = string
}

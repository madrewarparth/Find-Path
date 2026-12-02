terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_vpc" "existing" {
  id = var.vpc_id
}

data "aws_key_pair" "puppet" {
  key_name = var.key_name
}

data "aws_security_group" "app" {
  id = var.app_security_group_id
}

data "aws_security_group" "monitor" {
  id = var.monitor_security_group_id
}

resource "aws_instance" "app" {
  ami                    = var.app_ami
  instance_type          = var.instance_type
  subnet_id              = var.app_subnet_id
  key_name               = data.aws_key_pair.puppet.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "Agent"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_instance" "monitor" {
  ami                    = var.monitor_ami
  instance_type          = var.instance_type
  subnet_id              = var.monitor_subnet_id
  key_name               = data.aws_key_pair.puppet.key_name
  vpc_security_group_ids = [aws_security_group.monitor_sg.id]

  tags = {
    Name = "Nagios"
  }

  lifecycle {
    prevent_destroy = true
  }
}

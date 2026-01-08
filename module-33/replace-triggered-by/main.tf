terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.82.2"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

variable "ami_id" {
  type        = string
  default     = "ami-0ecb62995f68bb549"  # Amazon Linux 2 AMI in us-east-1
  description = "AMI ID for EC2 instance"
}

variable "instance_type" {
  type        = string
  default     = "t2.micro"
  description = "EC2 instance type"
}

# Base EC2 instance (used to create a custom AMI)
resource "aws_instance" "base" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "base-instance-for-ami"
  }
}

# Create a custom AMI from the base instance
resource "aws_ami_from_instance" "my_custom_ami" {
  name               = "my-custom-ami"
  source_instance_id = aws_instance.base.id
  depends_on         = [aws_instance.base]
}

# Example EC2 instance that will be replaced if the AMI changes
resource "aws_instance" "example_replace" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "example-replace-triggered-by"
  }

  lifecycle {
    replace_triggered_by = [
      aws_ami_from_instance.my_custom_ami.id
    ]
  }
}
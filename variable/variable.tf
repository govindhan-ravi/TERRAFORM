variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "ami" {
  type        = string
  default     = "ami-068c0051b15cdb816"
  description = "AMI ID"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "instance-type"
}

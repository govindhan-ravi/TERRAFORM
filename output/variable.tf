variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "ami" {
  type        = string
  default     = "ami-068c0051b15cdb816"
  description = "AWS ami"
}

variable "instance" {
  type        = string
  default     = "t2.micro"
  description = "AWS instance type"
}
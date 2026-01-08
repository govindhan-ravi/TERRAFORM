resource "aws_instance" "example_create" {
  ami           = "ami-068c0051b15cdb816"   # replace with a valid AMI ID in your region
  instance_type = "t2.micro"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "example-create-before-destroy"
  }
}

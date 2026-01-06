output "instance_id" {
  value       = aws_instance.myec2.id
  description = "The ID of the EC2 instance"
}

output "instance_public_ip" {
  value       = aws_instance.myec2.public_ip
  description = "The ID of the EC2 instance public ip"
}

output "instance_private_ip" {
  value       = aws_instance.myec2.private_ip
  description = "The ID of the EC2 instance private ip"
}



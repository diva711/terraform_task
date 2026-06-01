output "vpc_id" {
  value = aws_vpc.main.id
}

output "ec2_instance_id" {
  value = aws_subnet.main.id
}

output "public_ip" {
  value = aws_instance.main.public_ip
}
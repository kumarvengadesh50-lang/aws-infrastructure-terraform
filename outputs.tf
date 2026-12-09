output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_ec2_ip" {
  value = aws_instance.public.public_ip
}

output "private_ec2_ip" {
  value = aws_instance.private.private_ip
}

output "nat_gateway_ip" {
  value = aws_eip.nat.public_ip
}

output "website_url" {
  value = "http://${aws_instance.public.public_ip}"
}

output "public_ip_address" {
  value = aws_eip.bastion_eip.public_ip
}
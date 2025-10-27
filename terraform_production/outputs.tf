
output "instance_public_ip" {
  description = "The public IP address of the EC2 instance."
  value       = aws_eip.telebirr_client_eip.public_ip
}

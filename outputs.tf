output "public_ips" {
  value = var.public_ip_needed == true ? aws_instance.aws_instance[*].public_ip : []
}
output "private_ips" {
  value = aws_instance.aws_instance[*].private_ip
}

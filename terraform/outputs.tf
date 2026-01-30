output "instance_id" {
  description = "ID da instância EC2 gerenciada pelo Terraform"
  value       = aws_instance.estudo_ec2.id
}

output "public_ip" {
  description = "Endereço IP público da instância EC2"
  value       = aws_instance.estudo_ec2.public_ip
}

output "public_dns" {
  description = "DNS público da instância EC2"
  value       = aws_instance.estudo_ec2.public_dns
}

output "ec2_public_ip" {
  description = "Публічна IPv4 адреса вебсервера"
  value       = aws_instance.web_server.public_ip
}

output "vm_name" {
  description = "Ім'я EC2 інстансу"
  value       = "${var.prefix}-ec2-web"
}

output "ami_name" {
  description = "Назва образу AMI"
  value       = data.aws_ami.ubuntu_2404.name
}

output "website_url" {
  description = "Повна URL-адреса сайту"
  value       = "http://${aws_instance.web_server.public_ip}:${var.web_port}"
}
# Terraform Lab 3 — AWS Infrastructure (Variant 06)

Автоматизоване розгортання VPC + EC2 + Apache через Terraform (IaC).

## Prerequisites

- AWS CLI v2 налаштований (aws configure)
- Terraform >= 1.10.0
- S3 бакет для стану: tf-state-lab3-drebot-solomia-06

## Використання
``````bash
terraform init
terraform plan
terraform apply
terraform destroy
``````

## Outputs

- ec2_public_ip — публічна IP EC2
- vm_name       — ім'я ВМ
- ami_name      — назва образу AMI
- website_url   — http://<IP>:8080
"@ | Out-File -FilePath README.md -Encoding utf8
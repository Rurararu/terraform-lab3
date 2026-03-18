variable "prefix" {
  description = "Префікс для найменування ресурсів (ім'я-прізвище-варіант)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR блок для VPC"
  type        = string
  validation {
    condition     = can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$", var.vpc_cidr))
    error_message = "Необхідно вказати валідний IPv4 CIDR блок (наприклад, 10.6.0.0/16)."
  }
}

variable "subnet_a_cidr" {
  description = "CIDR для підмережі A (eu-central-1a)"
  type        = string
}

variable "subnet_b_cidr" {
  description = "CIDR для підмережі B (eu-central-1b)"
  type        = string
}

variable "web_port" {
  description = "TCP порт для Apache"
  type        = number
  validation {
    condition     = var.web_port >= 1024 && var.web_port <= 65535
    error_message = "Порт повинен бути в діапазоні 1024-65535."
  }
}

variable "apache_server_name" {
  description = "ServerName для Apache VirtualHost"
  type        = string
}

variable "apache_doc_root" {
  description = "DocumentRoot для Apache"
  type        = string
}
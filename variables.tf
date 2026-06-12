variable "aws_region" {
  description = "Região AWS usada no desafio."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefixo usado nos nomes dos recursos."
  type        = string
  default     = "aula07-terraform"
}

variable "environment" {
  description = "Ambiente do projeto."
  type        = string
  default     = "dev"
}

variable "db_name" {
  description = "Nome do banco criado no PostgreSQL."
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Usuário master do RDS PostgreSQL."
  type        = string
  default     = "appuser"
}

variable "db_password" {
  description = "Senha master do RDS PostgreSQL."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 8
    error_message = "A senha do RDS precisa ter pelo menos 8 caracteres."
  }
}

variable "db_engine_version" {
  description = "Versão do PostgreSQL solicitada no desafio."
  type        = string
  default     = "15.18"
}

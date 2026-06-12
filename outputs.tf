output "vpc_id" {
  description = "ID da VPC criada."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs das subnets públicas."
  value       = [aws_subnet.public_a.id, aws_subnet.public_b.id]
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas."
  value       = [aws_subnet.private_a.id, aws_subnet.private_b.id]
}

output "web_app_security_group_id" {
  description = "ID do Security Group web/app."
  value       = aws_security_group.web_app.id
}

output "rds_security_group_id" {
  description = "ID do Security Group do RDS."
  value       = aws_security_group.rds.id
}

output "ec2_public_ip" {
  description = "IP público da instância EC2."
  value       = aws_instance.web.public_ip
}

output "rds_endpoint" {
  description = "Endpoint do RDS PostgreSQL."
  value       = aws_db_instance.postgres.endpoint
}

output "s3_bucket_name" {
  description = "Nome do bucket S3."
  value       = aws_s3_bucket.app.bucket
}

output "api_gateway_url" {
  description = "URL base do API Gateway HTTP."
  value       = aws_apigatewayv2_api.http.api_endpoint
}

output "dynamodb_table_name" {
  description = "Nome da tabela DynamoDB."
  value       = aws_dynamodb_table.pedidos.name
}

# Desafio Aula 07 — Infra AWS com Terraform

Infraestrutura criada em uma única VPC na região `us-east-1`, sem NAT Gateway, sem ASG e sem ALB

## O que este projeto cria

- VPC `10.0.0.0/16` com DNS habilitado.
- 2 subnets públicas:
  - `10.0.1.0/24` em `us-east-1a`.
  - `10.0.2.0/24` em `us-east-1b`.
- 2 subnets privadas:
  - `10.0.11.0/24` em `us-east-1a`.
  - `10.0.12.0/24` em `us-east-1b`.
- Internet Gateway.
- Route table pública com rota `0.0.0.0/0` para o IGW.
- Route table privada sem rota de saída para internet.
- Security Group web/app com entrada HTTP/HTTPS da internet.
- Security Group RDS com entrada PostgreSQL `5432` somente a partir do SG web/app.
- EC2 `t3.micro` em subnet pública com Amazon Linux 2023, acesso por SSM e `httpd` via `user_data`.
- Lambda Node.js 20 com API Gateway HTTP e rota `POST /`.
- RDS PostgreSQL, `db.t3.micro`, single-AZ, 20 GB gp2, privado, backup de 7 dias.
- S3 com versionamento e Block Public Access total.
- DynamoDB `Pedidos` em `PAY_PER_REQUEST`, PK `clienteId`, SK `pedidoId` e GSI `status-index`.

## Pré-requisitos

- Conta AWS Free Tier ou ambiente compatível.
- AWS CLI autenticado.
- Terraform `>= 1.5`.

Confira sua autenticação:

```bash
aws sts get-caller-identity
```

## Como executar

Copie o arquivo de exemplo das variáveis:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edite a senha do RDS no `terraform.tfvars`:

```hcl
db_password = "UmaSenhaForte123!"
```

Execute o fluxo pedido na atividade:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

Depois de testar, destrua tudo para evitar cobrança:

```bash
terraform destroy
```

## Testes rápidos depois do apply

Acesse a EC2 pelo navegador usando o output `ec2_public_ip`:

```bash
curl http://IP_PUBLICO_DA_EC2
```

Teste a API Gateway usando o output `api_gateway_url`:

```bash
curl -X POST "$API_GATEWAY_URL/" \
  -H "content-type: application/json" \
  -d '{"clienteId":"c1","pedidoId":"p1","status":"novo"}'
```

## Outputs criados

- `vpc_id`
- `public_subnet_ids`
- `private_subnet_ids`
- `web_app_security_group_id`
- `rds_security_group_id`
- `ec2_public_ip`
- `rds_endpoint`
- `s3_bucket_name`
- `api_gateway_url`
- `dynamodb_table_name`

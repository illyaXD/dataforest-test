# Dataforest Test Task

- `Terraform` provisions the network, `EC2`, IAM resources, and `CloudFront`
- `user_data` bootstraps the EC2 instance with Docker and Docker Compose
- `Nginx` serves the frontend and proxies `/api` requests to the backend
- `PostgreSQL` runs in a separate container on the same EC2 instance

## Architecture

The infrastructure includes:

- `VPC`
- `Public Subnet`
- `Internet Gateway`
- `Route Table`
- `Security Group`
- `EC2` instance running Docker Compose
- `CloudFront` distribution in front of EC2

Request flow:

1. A user opens the `CloudFront` URL.
2. `CloudFront` forwards requests to the `EC2` instance.
3. `Nginx` serves the frontend static files.
4. Requests to `/api/*` are proxied to the backend service.
5. The backend connects to `PostgreSQL`.

## Repository Structure

- `terraform/` - AWS infrastructure code
- `app/` - Docker Compose stack, Nginx config, frontend, and backend example app

## Prerequisites

Before deployment, make sure you have:

- `Terraform >= 1.14`
- an AWS account
- AWS credentials configured locally via `aws configure`
- permissions for `VPC`, `EC2`, `IAM`, `CloudFront`, and `SSM`

Optional:

- an AWS EC2 Key Pair if you want SSH access

## Deployment

1. Go to the Terraform directory:

```bash
cd terraform
```

2. Initialize Terraform:

```bash
terraform init
```

3. Review the execution plan:

```bash
terraform plan
```

4. Apply the infrastructure:

```bash
terraform apply
```

## Configuration

Example variables are stored in `terraform/terraform.tfvars`.

Important variables:

- `aws_region` - deployment region
- `instance_type` - EC2 instance type
- `ssh_cidr` - source IP allowed to access port `22`
- `key_name` - optional EC2 key pair name
- `postgres_db` - database name
- `postgres_user` - database user
- `postgres_password` - database password

## Verification

After `terraform apply`, Terraform returns these outputs:

- `cloudfront_url`
- `ec2_public_dns`
- `ec2_public_ip`
- `application_directory`

Recommended verification order:

1. Open the `EC2` public DNS over HTTP and confirm the frontend loads.
2. Open the `CloudFront` URL and confirm the same page is served.
3. Use the frontend buttons to verify backend health and backend-to-database connectivity.

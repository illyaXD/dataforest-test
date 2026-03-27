variable "aws_region" {
  description = "AWS region for infrastructure deployment."
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name used in tags and resource names."
  type        = string
  default     = "dataforest"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "test"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Optional availability zone override for the subnet."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "ssh_cidr" {
  description = "CIDR allowed to access EC2 over SSH."
  type        = string
  default     = "0.0.0.0/0"
}

variable "allowed_http_cidrs" {
  description = "CIDR blocks allowed to access the EC2 web port."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "key_name" {
  description = "Optional existing AWS key pair name for SSH access."
  type        = string
  default     = null
}

variable "postgres_db" {
  description = "PostgreSQL database name."
  type        = string
  default     = "appdb"
}

variable "postgres_user" {
  description = "PostgreSQL user name."
  type        = string
  default     = "appuser"
}

variable "postgres_password" {
  description = "PostgreSQL user password."
  type        = string
  sensitive   = true
}

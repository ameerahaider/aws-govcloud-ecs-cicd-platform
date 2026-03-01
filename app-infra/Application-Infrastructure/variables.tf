# ------------------------------------------------------------------------------
# AWS region where resources will be deployed
# ------------------------------------------------------------------------------
variable "region" {
  description = "Region name"
  type        = string
}

# ------------------------------------------------------------------------------
# Name for the deployment used in tagging and resource naming
# ------------------------------------------------------------------------------
variable "name" {
  description = "Name Prefix"
  type        = string
}

variable "env" {
  description = "Name Prefix"
  type        = string
}

variable "account_id" {
  description = "Name Prefix"
  type        = string
}
# ------------------------------------------------------------------------------
# Workload VPC name and IPAM pool
# ------------------------------------------------------------------------------


variable "workload_vpc_id" {
  type = string
}

variable "workload_vpc_cidr" {
  type = string
}

variable "workload_subnets_ids" {
  type = list(string)
}

variable "db_vpc_id" {
  type = string
}

variable "db_subnets_ids" {
  type = list(string)
}

# ------------------------------------------------------------------------------
# CIDR block of the centralized network VPC (used for security group rules)
# ------------------------------------------------------------------------------
variable "network_vpc_cidr" {
  type = string
}

# ------------------------------------------------------------------------------
# Secrets Arn for Frontend
# ------------------------------------------------------------------------------
variable "frontend_secrets_arn" {
  type = string
}

# ------------------------------------------------------------------------------
# ECR repository name for the backend ECS container image
# ------------------------------------------------------------------------------
variable "frontend_repo_name" {
  type = string
}

# ------------------------------------------------------------------------------
# Secrets Arn for Backend
# ------------------------------------------------------------------------------
variable "backend_secrets_arn" {
  type = string
}

# ------------------------------------------------------------------------------
# ECR repository name for the frontend ECS container image
# ------------------------------------------------------------------------------
variable "backend_repo_name" {
  type = string
}

variable "repo_url" {
  description = "GitHub repo HTTPS or CodeStar location"
  type        = string
}

variable "frontend_cpu" {
  type        = string
  description = "ECS Task CPU"
}

variable "frontend_memory" {
  type        = string
  description = "ECS Task Memory"
}

variable "backend_cpu" {
  type        = string
  description = "ECS Task CPU"
}

variable "backend_memory" {
  type        = string
  description = "ECS Task Memory"
}
# ------------------------------------------------------------------------------
# Common tags to apply to all resources
# ------------------------------------------------------------------------------
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region     = "us-gov-east-1"
name       = "project"
env        = "dev"
account_id = "<Dev Account ID>"
repo_url   = "https://github.com/backend-repo"
# ------------------------------------------------------------------------------
# VPC Configurations for workload VPCs
# ------------------------------------------------------------------------------
workload_vpc_id      = "vpc-0edfd12dad39d059b"
workload_vpc_cidr    = "10.2.0.0/16"
workload_subnets_ids = ["subnet-021ef43e19da5ff37", "subnet-0367ca69ef9114298"]

db_vpc_id = "vpc-0769463e1baa09ab7"
//db_vpc_cidr    = "10.3.0.0/16"
db_subnets_ids = ["subnet-074336139b6d7e47b", "subnet-0c568117189f59993"]

# ------------------------------------------------------------------------------
# CIDR block of the centralized network VPC (used for security group rules)
# ------------------------------------------------------------------------------
network_vpc_cidr = "10.4.0.0/24"

# ------------------------------------------------------------------------------
# ECR repository name for the backend ECS service container image
# ------------------------------------------------------------------------------
backend_repo_name = "dev-backend-image"

backend_secrets_arn = "arn:aws-us-gov:secretsmanager:us-gov-east-1:<Dev Account ID>:secret:project/dev/backend-48bcic"

# ------------------------------------------------------------------------------
# ECR repository name for the frontend ECS profile container image
# ------------------------------------------------------------------------------
frontend_repo_name = "dev-frontend-image"

frontend_secrets_arn = "arn:aws-us-gov:secretsmanager:us-gov-east-1:<Dev Account ID>:secret:project/dev/frontend-xWJIt6"

frontend_cpu    = "256"
frontend_memory = "512"

backend_cpu    = "4096"
backend_memory = "8192"

# ------------------------------------------------------------------------------
# Common tags for all resources
# ------------------------------------------------------------------------------
tags = {
  Project     = "project"
  Owner       = "project"
  ManagedBy   = "Terraform"
  Environment = "Dev"
  CostCenter  = "DevResources"
}

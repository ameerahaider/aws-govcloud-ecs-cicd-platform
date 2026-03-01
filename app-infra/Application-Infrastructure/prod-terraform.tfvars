# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region     = "us-gov-east-1"
name       = "project"
env        = "prod"
account_id = "<Prod Account ID>"
repo_url   = "https://github.com/backend-repo"

# ------------------------------------------------------------------------------
# VPC Configurations for workload VPCs
# ------------------------------------------------------------------------------
workload_vpc_id      = "vpc-07b67ebc53a9172b4"
workload_vpc_cidr    = "10.0.0.0/16"
workload_subnets_ids = ["subnet-014d6155f385a99f4", "subnet-0d13abafeea443e03"]

db_vpc_id = "vpc-00e1a385ba2989c22"
//db_vpc_cidr    = "10.3.0.0/16"
db_subnets_ids = ["subnet-0145e2b5d15f0f5fe", "subnet-0a1a8b5ea8af3baf6"]

# ------------------------------------------------------------------------------
# CIDR block of the centralized network VPC (used for security group rules)
# ------------------------------------------------------------------------------
network_vpc_cidr = "10.4.0.0/24"

# ------------------------------------------------------------------------------
# ECR repository name for the backend ECS service container image
# ------------------------------------------------------------------------------
backend_repo_name = "prod-backend-image"

backend_secrets_arn = "arn:aws-us-gov:secretsmanager:us-gov-east-1:<Prod Account ID>:secret:project/prod/backend-H0ii9P"

# ------------------------------------------------------------------------------
# ECR repository name for the frontend ECS profile container image
# ------------------------------------------------------------------------------
frontend_repo_name = "prod-frontend-image"

frontend_secrets_arn = "arn:aws-us-gov:secretsmanager:us-gov-east-1:<Prod Account ID>:secret:project/prod/frontend-eeJN0X"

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
  Environment = "Prod"
  CostCenter  = "ProdResources"
}

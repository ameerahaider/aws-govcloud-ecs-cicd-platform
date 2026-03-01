# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region       = "us-gov-east-1"
name         = "project"
env          = "prod"
alb_prefix   = "-prod"
idle_timeout = 60

# ------------------------------------------------------------------------------
# Network VPC configuration
# ------------------------------------------------------------------------------
vpc_id            = "vpc-0642e8de2fb2e0369"
public_subnet_ids = ["subnet-0c8e9e4a3fdf08e6e", "subnet-068e0b4dcea450703"]

# ------------------------------------------------------------------------------
# ALB Domains
# ------------------------------------------------------------------------------
frontend_alb_domain = "project.com"

backend_alb_domain = "backend-prod.project.com"

# ------------------------------------------------------------------------------
# Common tags for all resources
# ------------------------------------------------------------------------------
tags = {
  Project     = "project"
  Owner       = "project"
  ManagedBy   = "Terraform"
  Environment = "Networking"
  CostCenter  = "NetworkingResources"
}

# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region     = "us-gov-east-1"
name       = "project"
env        = "dev"
account_id = "<Dev Account ID>"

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

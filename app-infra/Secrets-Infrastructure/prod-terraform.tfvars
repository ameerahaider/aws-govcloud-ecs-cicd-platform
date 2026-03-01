# ------------------------------------------------------------------------------
# Core environment configuration
# ------------------------------------------------------------------------------
region     = "us-gov-east-1"
name       = "project"
env        = "prod"
account_id = "<Prod Account ID>"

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

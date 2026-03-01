# ------------------------------------------------------------------------------
# Terraform backend configuration for state management
# ------------------------------------------------------------------------------
terraform {
  backend "s3" {
    bucket         = "project-prod-terraform-state-bucket"
    key            = "infrastructure/terraform.tfstate"
    region         = "us-gov-east-1"
    dynamodb_table = "project-prod-terraform-state-lock"
    encrypt        = true
  }
}

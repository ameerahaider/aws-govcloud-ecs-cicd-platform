terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.44.0"
    }
  }
  # ------------------------------------------------------------------------------
  # Terraform backend configuration for state management
  # ------------------------------------------------------------------------------
  backend "s3" {
    bucket         = "project-network-tf-state-bucket"
    key            = "infrastructure/terraform.json"
    region         = "us-gov-east-1"
    dynamodb_table = "project-network-tf-state-lock"
    encrypt        = true
  }
}



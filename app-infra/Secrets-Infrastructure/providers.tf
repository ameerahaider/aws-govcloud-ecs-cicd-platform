# ------------------------------------------------------------------------------
# AWS Provider Configuration
# ------------------------------------------------------------------------------
provider "aws" {
  region = var.region

  assume_role {
    role_arn     = "arn:aws-us-gov:iam::${var.account_id}:role/project-${var.env}-secrets-infra-tf"
    session_name = "terraform-session"
  }
}

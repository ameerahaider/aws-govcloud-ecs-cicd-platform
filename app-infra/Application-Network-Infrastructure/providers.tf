# ------------------------------------------------------------------------------
# AWS Provider Configuration
# ------------------------------------------------------------------------------
provider "aws" {
  region = var.region

  assume_role {
    role_arn     = "arn:aws-us-gov:iam::<Networking Account ID>:role/project-${var.env}-app-network-infra-tf"
    session_name = "terraform-session"
  }
}

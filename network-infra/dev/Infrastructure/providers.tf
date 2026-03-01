# ------------------------------------------------------------------------------
# AWS Provider Configuration
# ------------------------------------------------------------------------------
provider "aws" {
  region = var.region

  assume_role {
    role_arn     = "arn:aws-us-gov:iam::<Dev Account ID>:role/TerraformExecutionRole"
    session_name = "terraform-session"
  }
}

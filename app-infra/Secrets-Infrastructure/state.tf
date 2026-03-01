# state.tf
terraform {
  backend "s3" {
    bucket         = ""
    key            = "terraform.json"
    region         = "us-gov-east-1"
    dynamodb_table = ""
    encrypt        = true
  }
}

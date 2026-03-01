variable "name" {
  description = "Name of the project (e.g. myproduct-myapp)"
  type        = string
}

variable "env" {
  description = "Environment name (e.g. dev, stage)"
  type        = string
}

variable "secrets_arn" {
  description = "Secrets Manager ARN containing DB creds"
  type        = string
}

variable "repo_url" {
  description = "GitHub repo HTTPS or CodeStar location"
  type        = string
}

variable "vpc_id" {
  description = "VPC where CodeBuild should run"
  type        = string
}

variable "subnet_ids" {
  description = "List of private subnet IDs for CodeBuild VPC config"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# Tags to apply to ALB resources
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to ALB and related resources"
}

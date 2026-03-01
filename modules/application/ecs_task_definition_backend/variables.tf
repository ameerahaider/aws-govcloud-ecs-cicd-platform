# ------------------------------------------------------------------------------
# Name prefix used for resource naming
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Name prefix used for resource naming"
}

variable "cpu" {
  type        = string
  description = "ECS Task CPU"
}

variable "memory" {
  type        = string
  description = "ECS Task Memory"
}

# ------------------------------------------------------------------------------
# ECR repository name for container image
# ------------------------------------------------------------------------------
variable "repo_name" {
  type        = string
  description = "ECR repository name for the container image"
}

# ------------------------------------------------------------------------------
# Tags to apply to created resources
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to created resources"
}

# ------------------------------------------------------------------------------
# Arn of the Environment secrets ARN ECS task can read
# ------------------------------------------------------------------------------
variable "env_secrets_arn" {
  type        = string
  description = "Additional environment Secrets Manager ARN(s) ECS task can read"
}

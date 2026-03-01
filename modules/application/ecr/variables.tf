# ------------------------------------------------------------------------------
# ECR repository name
# ------------------------------------------------------------------------------
variable "repo_name" {
  type        = string
  description = "Name of the ECR repository for storing Docker container images (e.g., 'project-backend')"
}

# ------------------------------------------------------------------------------
# Tags for ECR repository
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ECR repository for cost tracking and resource management"
  default     = {}
}

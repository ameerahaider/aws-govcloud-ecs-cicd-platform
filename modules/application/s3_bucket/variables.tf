# ------------------------------------------------------------------------------
# Prefix or environment name to prepend to bucket name
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Prefix or environment name to prepend to bucket name (e.g., 'project', 'dev', 'prod')"
}

# ------------------------------------------------------------------------------
# Unique name part of the S3 bucket
# ------------------------------------------------------------------------------
variable "bucket_name" {
  type        = string
  description = "Unique name part of the S3 bucket (e.g., 'documents', 'assets', 'logs')"
}

# ------------------------------------------------------------------------------
# S3 bucket Policy File Name
# ------------------------------------------------------------------------------
variable "policy_name" {
  type        = string
}

# ------------------------------------------------------------------------------
# Access logs bucket ID for storing bucket access logs
# ------------------------------------------------------------------------------
variable "access_logs_bucket_id" {
  type        = string
  description = "ID of the S3 bucket for storing access logs (must exist and be in the same region)"
}

# ------------------------------------------------------------------------------
# Tags to apply to the S3 bucket
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the S3 bucket for cost tracking and resource management"
  default     = {}
}

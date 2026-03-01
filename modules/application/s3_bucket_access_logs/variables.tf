# ------------------------------------------------------------------------------
# Prefix or environment name to prepend to bucket name
# ------------------------------------------------------------------------------
variable "name" {
  type        = string
  description = "Prefix or environment name to prepend to bucket name"
}

# ------------------------------------------------------------------------------
# Unique name part of the S3 bucket
# ------------------------------------------------------------------------------
variable "bucket_name" {
  type        = string
  description = "Unique name part of the S3 bucket"
}

# ------------------------------------------------------------------------------
# S3 bucket Policy File Name
# ------------------------------------------------------------------------------
variable "policy_name" {
  type        = string
  description = "S3 bucket Policy File Name"
}

# ------------------------------------------------------------------------------
# Tags to apply to the S3 bucket
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the S3 bucket"
}

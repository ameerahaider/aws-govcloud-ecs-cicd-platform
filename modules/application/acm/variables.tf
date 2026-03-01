# ------------------------------------------------------------------------------
# Domain name for SSL certificate
# ------------------------------------------------------------------------------
variable "domain_name" {
  type        = string
  description = "The domain name for which to create the SSL certificate (e.g., api.project.com)"
}

# ------------------------------------------------------------------------------
# Tags to apply to ACM certificate resources
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ACM certificate and related resources for cost tracking and resource management"
  default     = {}
}

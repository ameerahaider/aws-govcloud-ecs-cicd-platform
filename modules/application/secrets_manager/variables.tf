# ------------------------------------------------------------------------------
# Name of the Secrets Manager secret to create
# ------------------------------------------------------------------------------
variable "secret_name" {
  type        = string
  description = "Name of the Secrets Manager secret to create"
}

# ------------------------------------------------------------------------------
# Tags to apply to the Secrets Manager secret
# ------------------------------------------------------------------------------
variable "tags" {
  type        = map(string)
  description = "Tags to apply to the Secrets Manager secret"
}

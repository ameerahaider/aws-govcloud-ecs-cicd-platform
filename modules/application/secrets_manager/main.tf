# ------------------------------------------------------------------------------
# Create a Secrets Manager secret with specified name and tags
# ------------------------------------------------------------------------------
resource "aws_secretsmanager_secret" "this" {
  name = var.secret_name
  tags = var.tags
}

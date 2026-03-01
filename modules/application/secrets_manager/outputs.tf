# ------------------------------------------------------------------------------
# Output the ARN of the Secrets Manager secret
# ------------------------------------------------------------------------------
output "secret_arn" {
  description = "ARN of the Secrets Manager secret"
  value       = aws_secretsmanager_secret.this.arn
}

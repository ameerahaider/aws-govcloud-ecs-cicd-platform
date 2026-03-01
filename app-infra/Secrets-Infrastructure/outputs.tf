# ------------------------------------------------------------------------------
# Output the ARN of the Secrets Manager secret
# ------------------------------------------------------------------------------
output "frontend_secret_arn" {
  description = "ARN of the Secrets Manager secret"
  value       = module.frontend_secrets_manager.secret_arn
}

# ------------------------------------------------------------------------------
# Output the ARN of the Secrets Manager secret
# ------------------------------------------------------------------------------
output "backend_secret_arn" {
  description = "ARN of the Secrets Manager secret"
  value       = module.backend_secrets_manager.secret_arn
}


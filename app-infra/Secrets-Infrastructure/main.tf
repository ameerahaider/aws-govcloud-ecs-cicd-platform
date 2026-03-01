# ------------------------------------------------------------------------------
# Application infrastructure for Dev Frontend
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Frontend component: environment secrets in Secrets Manager
# ------------------------------------------------------------------------------
module "frontend_secrets_manager" {
  source      = "../../modules/application/secrets_manager"
  secret_name = "project/${var.env}/frontend"
  tags        = var.tags
}

# ------------------------------------------------------------------------------
# Application infrastructure for Dev Backend
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# backend component: environment secrets in Secrets Manager
# ------------------------------------------------------------------------------
module "backend_secrets_manager" {
  source      = "../../modules/application/secrets_manager"
  secret_name = "project/${var.env}/backend"
  tags        = var.tags
}

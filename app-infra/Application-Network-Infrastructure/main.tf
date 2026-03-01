# ------------------------------------------------------------------------------
# Networking Resources for Dev ECS application
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Create S3 Bucket for Access Logging
# ------------------------------------------------------------------------------
module "s3_access_logs" {
  source      = "../../modules/application/s3_bucket_access_logs"
  name        = "${var.name}-${var.env}"
  bucket_name = "access-logs"
  policy_name = "s3_bucket_policy.tftpl"
  tags        = var.tags
}

module "s3_alb_access_logs" {
  source                = "../../modules/application/s3_bucket"
  name                  = "${var.name}-${var.env}"
  bucket_name           = "alb-logs"
  policy_name           = "s3_bucket_policy_elb.tftpl"
  access_logs_bucket_id = module.s3_access_logs.bucket_id
  tags                  = var.tags
}

# ------------------------------------------------------------------------------
# Certificate for Application Load Balancer (ALB)
# ------------------------------------------------------------------------------
module "alb_acm" {
  source      = "../../modules/application/acm"
  domain_name = "*.project.com"
  tags        = var.tags
}

# ------------------------------------------------------------------------------
# Target group for the Application Load Balancer (ALB)
# - Used to register ECS service targets
# ------------------------------------------------------------------------------
module "target_group_frontend" {
  source            = "../../modules/application/alb_target_group"
  name              = "${var.name}${var.alb_prefix}-frontend"
  port              = "8080"
  health_check_path = "/"
  status_code       = "200"
  vpc_id            = var.vpc_id
  tags              = var.tags
}

module "target_group_backend" {
  source            = "../../modules/application/alb_target_group"
  name              = "${var.name}${var.alb_prefix}-backend"
  port              = "8000"
  health_check_path = "/admin"
  status_code       = "301"
  vpc_id            = var.vpc_id
  tags              = var.tags
}

# ------------------------------------------------------------------------------
# Application Load Balancer (ALB) for ECS
# - Deployed in public subnets of the Network VPC
# ------------------------------------------------------------------------------
module "alb" {
  source              = "../../modules/application/alb"
  name                = "${var.name}${var.alb_prefix}-frontend"
  vpc_id              = var.vpc_id
  public_subnets      = var.public_subnet_ids
  target_group_arn    = module.target_group_frontend.tg_arn
  acm_certificate_arn = "arn:aws-us-gov:acm:us-gov-east-1:<Networking Account ID>:certificate/af7dc29c-30d9-481e-88b7-e3a088d5f909"
  alb_domain          = var.frontend_alb_domain
  logs_bucket         = module.s3_alb_access_logs.bucket_id
  idle_timeout        = 60
  tags                = var.tags
}

module "alb_backend" {
  source              = "../../modules/application/alb"
  name                = "${var.name}${var.alb_prefix}-backend"
  vpc_id              = var.vpc_id
  public_subnets      = var.public_subnet_ids
  target_group_arn    = module.target_group_backend.tg_arn
  acm_certificate_arn = module.alb_acm.acm_arn
  alb_domain          = var.backend_alb_domain
  logs_bucket         = module.s3_alb_access_logs.bucket_id
  idle_timeout        = var.idle_timeout
  tags                = var.tags
}


# ------------------------------------------------------------------------------
# Create S3 Bucket for Access Logging
# ------------------------------------------------------------------------------
module "s3_access_logs" {
  source      = "../../modules/application/s3_bucket_access_logs"
  name        = "${var.name}-${var.env}"
  bucket_name = "app-access-logs"
  policy_name = "s3_bucket_policy.tftpl"
  tags        = var.tags
}

# ------------------------------------------------------------------------------
# Create S3 Bucket for NLB Access Logging
# ------------------------------------------------------------------------------
module "s3_access_logs_nlb" {
  source                = "../../modules/application/s3_bucket"
  name                  = "${var.name}-${var.env}"
  bucket_name           = "access-logs-nlb"
  policy_name           = "s3_bucket_policy_elb.tftpl"
  access_logs_bucket_id = module.s3_access_logs.bucket_id
  tags                  = var.tags
}

# ------------------------------------------------------------------------------
# Security group for Application Load Balancer (ALB)
# ------------------------------------------------------------------------------
module "nlb_sg" {
  source       = "../../modules/application/nlb_sg"
  name         = "${var.name}-${var.env}"
  vpc_id       = var.workload_vpc_id
  network_cidr = var.network_vpc_cidr
  tags         = var.tags
}

# ------------------------------------------------------------------------------
# Target group for the Network Load Balancer (NLB)
# - Used to register ECS service targets
# ------------------------------------------------------------------------------
module "target_group_frontend" {
  source            = "../../modules/application/nlb_target_group"
  name              = "${var.name}-${var.env}-frontend"
  port              = "80"
  health_check_path = "/"
  vpc_id            = var.workload_vpc_id
  tags              = var.tags
}

module "target_group_backend" {
  source            = "../../modules/application/nlb_target_group"
  name              = "${var.name}-${var.env}-backend"
  port              = "80"
  health_check_path = "/admin"
  vpc_id            = var.workload_vpc_id
  tags              = var.tags
}

# ------------------------------------------------------------------------------
# Application Load Balancer (ALB) for ECS
# - Deployed in public subnets of the Network VPC
# ------------------------------------------------------------------------------
module "nlb_frontend" {
  source          = "../../modules/application/nlb"
  name            = "${var.name}-${var.env}-frontend"
  vpc_id          = var.workload_vpc_id
  public_subnets  = var.workload_subnets_ids
  sg_id           = module.nlb_sg.sg_id
  tg_arn          = module.target_group_frontend.tg_arn
  port            = "8080"
  alb_logs_bucket = module.s3_access_logs_nlb.bucket_id
  tags            = var.tags
}

module "nlb_backend" {
  source          = "../../modules/application/nlb"
  name            = "${var.name}-${var.env}-backend"
  vpc_id          = var.workload_vpc_id
  public_subnets  = var.workload_subnets_ids
  sg_id           = module.nlb_sg.sg_id
  tg_arn          = module.target_group_backend.tg_arn
  port            = "8000"
  alb_logs_bucket = module.s3_access_logs_nlb.bucket_id
  tags            = var.tags
}

# ------------------------------------------------------------------------------
# Create ECS security group
# Allows inbound HTTP (port 80) from the network VPC CIDR
# ------------------------------------------------------------------------------
module "ecs_sg" {
  source   = "../../modules/application/ecs_sg"
  name     = "${var.name}-${var.env}"
  vpc_id   = var.workload_vpc_id
  vpc_cidr = var.workload_vpc_cidr
  tags     = var.tags
}

# ------------------------------------------------------------------------------
# Application infrastructure for Dev Frontend
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Frontend component: ECR repository for container image
# ------------------------------------------------------------------------------
module "frontend_ecs_cluster" {
  source       = "../../modules/application/ecs_cluster"
  name         = "${var.name}-${var.env}"
  service_type = "frontend"
  tags         = var.tags
}

# ------------------------------------------------------------------------------
# frontend component: ECS cluster
# ------------------------------------------------------------------------------
module "frontend_ecr" {
  source    = "../../modules/application/ecr"
  repo_name = "${var.name}-${var.frontend_repo_name}"
  tags      = var.tags
}

# ------------------------------------------------------------------------------
# frontend component: ECS task definition
# ------------------------------------------------------------------------------
module "frontend_task_definition" {
  source          = "../../modules/application/ecs_task_definition_frontend"
  name            = "${var.name}-${var.env}"
  repo_name       = "${var.name}-${var.frontend_repo_name}"
  env_secrets_arn = var.frontend_secrets_arn
  cpu             = var.frontend_cpu    //"256"
  memory          = var.frontend_memory //"512"
  tags            = var.tags
}

# ------------------------------------------------------------------------------
# frontend (frontend) component: ECS service
# Uses frontend ECS cluster and task definition
# ------------------------------------------------------------------------------
module "frontend_ecs_service" {
  source = "../../modules/application/ecs_service"
  name   = "${var.name}-${var.env}"
  //name             = var.name
  service_type     = "frontend"
  service_port     = "8080"
  target_group_arn = module.target_group_frontend.tg_arn
  cluster_name     = module.frontend_ecs_cluster.cluster_name
  task_def_arn     = module.frontend_task_definition.task_definition_arn
  private_subnets  = [var.workload_subnets_ids[0]]
  ecs_sg_id        = module.ecs_sg.frontend_ecs_sg
  tags             = var.tags
}

# ------------------------------------------------------------------------------
# Application infrastructure for Dev Backend
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# backend component: ECR repository for container image
# ------------------------------------------------------------------------------
module "backend_ecr" {
  source    = "../../modules/application/ecr"
  repo_name = "${var.name}-${var.backend_repo_name}"
  tags      = var.tags
}

# ------------------------------------------------------------------------------
# backend component: ECS cluster
# ------------------------------------------------------------------------------
module "backend_ecs_cluster" {
  source       = "../../modules/application/ecs_cluster"
  name         = "${var.name}-${var.env}"
  service_type = "backend"
  tags         = var.tags
}

# ------------------------------------------------------------------------------
# backend component: ECS task definition
# ------------------------------------------------------------------------------
module "backend_task_definition" {
  source    = "../../modules/application/ecs_task_definition_backend"
  name      = "${var.name}-${var.env}"
  repo_name = "${var.name}-${var.backend_repo_name}"
  //s3_bucket_arn         = module.s3.bucket_arn
  //cognito_user_pool_arn = "arn:aws:cognito-idp:us-west-2:912994804605:userpool/us-west-2_8e32YPrsk"
  //log_group_arn         = module.log_group.log_group_arn
  //sqs_queue_arn         = module.sqs.queue_arn
  //secrets_arn     = var.backend_secrets_arn
  env_secrets_arn = var.backend_secrets_arn
  cpu             = var.backend_cpu    //"256"
  memory          = var.backend_memory //"512"
  tags            = var.tags
}

# ------------------------------------------------------------------------------
# backend component: ECS backend
# Uses backend ECS cluster and task definition
# ------------------------------------------------------------------------------
module "backend_ecs_service" {
  source = "../../modules/application/ecs_service"
  name   = "${var.name}-${var.env}"
  //name             = var.name
  service_type     = "backend"
  service_port     = "8000"
  target_group_arn = module.target_group_backend.tg_arn
  cluster_name     = module.backend_ecs_cluster.cluster_name
  task_def_arn     = module.backend_task_definition.task_definition_arn
  private_subnets  = [var.workload_subnets_ids[0]]
  ecs_sg_id        = module.ecs_sg.backend_ecs_sg
  tags             = var.tags
}

# ------------------------------------------------------------------------------
# Create S3 Bucket for Application Documents
# ------------------------------------------------------------------------------
module "s3_documents" {
  source                = "../../modules/application/s3_bucket"
  name                  = "${var.name}-${var.env}"
  bucket_name           = "documents"
  policy_name           = "s3_bucket_policy.tftpl"
  access_logs_bucket_id = module.s3_access_logs.bucket_id
  tags = merge(var.tags, {
    "aws-control-tower-backupdaily" = "true"
  })
}

module "codebuild_migrate" {
  source = "../../modules/application/codebuild_migrate"

  name        = var.name
  env         = var.env
  secrets_arn = var.backend_secrets_arn
  repo_url    = var.repo_url
  vpc_id      = var.db_vpc_id
  subnet_ids  = var.db_subnets_ids
  tags        = var.tags
}

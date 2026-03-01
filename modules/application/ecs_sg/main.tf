# ------------------------------------------------------------------------------
# Security group for ECS Front tasks allowing inbound HTTP from network VPC CIDR
# ------------------------------------------------------------------------------
resource "aws_security_group" "frontend_ecs_sg" {
  name        = "${var.name}-frontend-ecs-sg"
  description = "Security group for ECS Front tasks"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.tags
}

# ------------------------------------------------------------------------------
# Security group for ECS Backend tasks allowing inbound HTTP from profile ECS SG
# ------------------------------------------------------------------------------
resource "aws_security_group" "backend_ecs_sg" {
  name        = "${var.name}-backend-ecs-sg"
  description = "Security group for ECS Backend tasks"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.tags
}

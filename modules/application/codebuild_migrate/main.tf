# modules/application/codebuild_migrate/main.tf

# ------------------------------------------------------------------------------
# Create an IAM role for CodeBuild with assume role policy for CodeBuild service
# ------------------------------------------------------------------------------
resource "aws_iam_role" "codebuild" {
  name = "${var.name}-migrate-${var.env}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "codebuild.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# ------------------------------------------------------------------------------
# Create IAM policy for CodeBuild with permissions for Secrets Manager, CloudWatch, VPC networking, and CodeConnections
# ------------------------------------------------------------------------------
resource "aws_iam_role_policy" "codebuild_policy" {
  role = aws_iam_role.codebuild.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "SecretsManagerAccess"
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue"
        ]
        Resource = var.secrets_arn
      },
      {
        Sid    = "CloudWatchLogsAccess"
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "*"
      },
      {
        Sid    = "VpcNetworking"
        Effect = "Allow"
        Action = [
          "ec2:CreateNetworkInterface",
          "ec2:DescribeNetworkInterfaces",
          "ec2:DeleteNetworkInterface",
          "ec2:DescribeSubnets",
          "ec2:DescribeSecurityGroups",
          "ec2:DescribeVpcs",
          "ec2:*"
        ]
        Resource = "*"
      },
      {
        "Effect" : "Allow",
        "Action" : "codeconnections:*",
        "Resource" : "*"
      }
    ]
  })
}

# ------------------------------------------------------------------------------
# Create security group for CodeBuild with egress access to all destinations
# ------------------------------------------------------------------------------
resource "aws_security_group" "codebuild" {
  name        = "${var.name}-codebuild-${var.env}"
  description = "Security group for CodeBuild ${var.env}"
  vpc_id      = var.vpc_id

  # Allow all egress
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.name}-codebuild-${var.env}"
  }
}

# ------------------------------------------------------------------------------
# Create CodeStar connection for GitHub repository access
# ------------------------------------------------------------------------------
resource "aws_codestarconnections_connection" "codestar" {
  name          = "${var.name}-${var.env}"
  provider_type = "GitHub"
}

# ------------------------------------------------------------------------------
# Create CodeBuild project for running Django migrations with VPC configuration
# ------------------------------------------------------------------------------
resource "aws_codebuild_project" "this" {
  name         = "${var.name}-${var.env}-backend-migration"
  description  = "Run Django migrations for ${var.name} in ${var.env}"
  service_role = aws_iam_role.codebuild.arn

  artifacts {
    type = "NO_ARTIFACTS"
  }

  environment {
    compute_type    = "BUILD_GENERAL1_SMALL"
    image           = "aws/codebuild/standard:7.0"
    type            = "LINUX_CONTAINER"
    privileged_mode = false

    environment_variable {
      name  = "SECRETS_ARN"
      value = var.secrets_arn
    }
  }

  source {
    type            = "GITHUB"
    location        = var.repo_url
    git_clone_depth = 1
    buildspec       = file("${path.module}/buildspec-migrate.yml")

    auth {
      type     = "CODECONNECTIONS"
      resource = aws_codestarconnections_connection.codestar.arn
    }
  }

  source_version = var.env

  vpc_config {
    vpc_id             = var.vpc_id
    subnets            = var.subnet_ids
    security_group_ids = [aws_security_group.codebuild.id]
  }

  tags = {
    Name        = "${var.name}-migrate-${var.env}"
    Environment = var.env
  }
}

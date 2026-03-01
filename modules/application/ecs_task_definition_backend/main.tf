# ------------------------------------------------------------------------------
# Get current AWS caller identity (account info)
# ------------------------------------------------------------------------------
data "aws_caller_identity" "current" {}

# ------------------------------------------------------------------------------
# Get current AWS region info
# ------------------------------------------------------------------------------
data "aws_region" "current" {}

# ------------------------------------------------------------------------------
# Create CloudWatch log group for ECS service logs with 7 days retention
# ------------------------------------------------------------------------------
resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.name}-backend"
  retention_in_days = 7
  tags              = var.tags
}

# ------------------------------------------------------------------------------
# IAM role for ECS task execution with trust policy for ECS tasks service
# ------------------------------------------------------------------------------
resource "aws_iam_role" "execution_role" {
  name = "${var.name}-backend-ecs-execution-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
  })
  tags = var.tags
}

# ------------------------------------------------------------------------------
# Attach AWS managed ECS execution policy to the execution role
# ------------------------------------------------------------------------------
resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role       = aws_iam_role.execution_role.name
  policy_arn = "arn:aws-us-gov:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ------------------------------------------------------------------------------
# IAM role for ECS tasks with trust policy for ECS tasks service
# ------------------------------------------------------------------------------
resource "aws_iam_role" "ecs_task_execution" {
  name = "${var.name}-backend-ecs-task-execution-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole",
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      },
      Effect = "Allow"
    }]
  })
}

# ------------------------------------------------------------------------------
# Custom IAM policy to allow ECS tasks access to S3, Cognito, CloudWatch Logs,
# SQS, and Secrets Manager resources
# ------------------------------------------------------------------------------
resource "aws_iam_policy" "ecs_task_access" {
  name        = "${var.name}-backend-ecs-access-policy"
  description = "Policy to allow ECS task access to ECR, S3, Secrets Manager"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        "Effect" : "Allow",
        "Action" : [
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "AllowSecretManagerAccess",
        "Effect" : "Allow",
        "Action" : [
          "secretsmanager:GetSecretValue"
        ],
        "Resource" : [
          "${var.env_secrets_arn}"
        ]
      },
      {
        "Sid" : "S3BucketAccess",
        "Effect" : "Allow",
        "Action" : [
          "s3:GetObject",
          "s3:PutObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ],
        "Resource" : [
          "arn:aws-us-gov:s3:::project-*"
        ]
      },
      {
        "Sid" : "AllowBedrockAccess",
        "Effect" : "Allow",
        "Action" : [
          "bedrock:InvokeModel",
          "bedrock:ListModels",
          "bedrock:DescribeModel"
        ],
        "Resource" : "*"
      }
    ]
  })
}

# ------------------------------------------------------------------------------
# Attach the custom ECS task access policy to the ECS task execution role
# ------------------------------------------------------------------------------
resource "aws_iam_role_policy_attachment" "ecs_policy_attach" {
  role       = aws_iam_role.ecs_task_execution.name
  policy_arn = aws_iam_policy.ecs_task_access.arn
}

# ------------------------------------------------------------------------------
# Attach the custom ECS task access policy to the ECS execution role
# ------------------------------------------------------------------------------
resource "aws_iam_role_policy_attachment" "ecs_policy_attach1" {
  role       = aws_iam_role.execution_role.name
  policy_arn = aws_iam_policy.ecs_task_access.arn
}

# ------------------------------------------------------------------------------
# ECS task definition for Fargate with resource specs, roles, and container definitions
# ------------------------------------------------------------------------------
resource "aws_ecs_task_definition" "this" {
  family                   = "${var.name}-backend-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu    //"256"
  memory                   = var.memory //"512"
  execution_role_arn       = aws_iam_role.execution_role.arn
  task_role_arn            = aws_iam_role.ecs_task_execution.arn
  container_definitions = jsonencode([
    {
      name         = "backend"
      image        = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${data.aws_region.current.id}.amazonaws.com/${var.repo_name}:latest"
      portMappings = [{ containerPort = 8000, hostPort = 8000 }]

      secrets = [
        {
          name      = "ANTHROPIC_API_KEY"
          valueFrom = "${var.env_secrets_arn}:ANTHROPIC_API_KEY::"
        },
        {
          name      = "CLOUDFARE_API_TOKEN"
          valueFrom = "${var.env_secrets_arn}:CLOUDFARE_API_TOKEN::"
        },
        {
          name      = "CLOUDFLARE_PUBLIC_URL"
          valueFrom = "${var.env_secrets_arn}:CLOUDFLARE_PUBLIC_URL::"
        },
        {
          name      = "CLOUDFLARE_R2_ACCESS_KEY_ID"
          valueFrom = "${var.env_secrets_arn}:CLOUDFLARE_R2_ACCESS_KEY_ID::"
        },
        {
          name      = "CLOUDFLARE_R2_ENDPOINT"
          valueFrom = "${var.env_secrets_arn}:CLOUDFLARE_R2_ENDPOINT::"
        },
        {
          name      = "CLOUDFLARE_R2_SECRET_ACCESS_KEY"
          valueFrom = "${var.env_secrets_arn}:CLOUDFLARE_R2_SECRET_ACCESS_KEY::"
        },
        {
          name      = "DB_HOST"
          valueFrom = "${var.env_secrets_arn}:DB_HOST::"
        },
        {
          name      = "DB_NAME"
          valueFrom = "${var.env_secrets_arn}:DB_NAME::"
        },
        {
          name      = "DB_PASSWORD"
          valueFrom = "${var.env_secrets_arn}:DB_PASSWORD::"
        },
        {
          name      = "DB_PORT"
          valueFrom = "${var.env_secrets_arn}:DB_PORT::"
        },
        {
          name      = "DB_USER"
          valueFrom = "${var.env_secrets_arn}:DB_USER::"
        },
        {
          name      = "DEBUG"
          valueFrom = "${var.env_secrets_arn}:DEBUG::"
        },
        {
          name      = "EMAIL_HOST_PASSWORD"
          valueFrom = "${var.env_secrets_arn}:EMAIL_HOST_PASSWORD::"
        },
        {
          name      = "EMAIL_HOST_USER"
          valueFrom = "${var.env_secrets_arn}:EMAIL_HOST_USER::"
        },
        {
          name      = "FRONTEND_AUTH_CALLBACK_URL"
          valueFrom = "${var.env_secrets_arn}:FRONTEND_AUTH_CALLBACK_URL::"
        },
        {
          name      = "FRONTEND_PROD_AUTH_CALLBACK_URL"
          valueFrom = "${var.env_secrets_arn}:FRONTEND_PROD_AUTH_CALLBACK_URL::"
        },
        {
          name      = "GEMINI_API_KEY"
          valueFrom = "${var.env_secrets_arn}:GEMINI_API_KEY::"
        },
        {
          name      = "GOOGLE_CLIENT_ID"
          valueFrom = "${var.env_secrets_arn}:GOOGLE_CLIENT_ID::"
        },
        {
          name      = "GOOGLE_CLIENT_SECRET"
          valueFrom = "${var.env_secrets_arn}:GOOGLE_CLIENT_SECRET::"
        },
        {
          name      = "GOOGLE_REDIRECT_URI"
          valueFrom = "${var.env_secrets_arn}:GOOGLE_REDIRECT_URI::"
        },
        {
          name      = "AWS_BUCKET_NAME"
          valueFrom = "${var.env_secrets_arn}:AWS_BUCKET_NAME::"
        },
        {
          name      = "AWS_REGION"
          valueFrom = "${var.env_secrets_arn}:AWS_REGION::"
        },
        {
          name      = "COURTLISTENER_API_KEY"
          valueFrom = "${var.env_secrets_arn}:COURTLISTENER_API_KEY::"
        }
      ]


      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = "/ecs/${var.name}-backend"
          awslogs-region        = "${data.aws_region.current.id}"
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
  tags = var.tags
}

#

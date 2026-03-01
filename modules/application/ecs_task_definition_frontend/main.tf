# ------------------------------------------------------------------------------
# Data sources to get current AWS caller identity and region
# ------------------------------------------------------------------------------
data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

# ------------------------------------------------------------------------------
# Create CloudWatch Log Group for ECS task logs with 7-day retention
# ------------------------------------------------------------------------------
resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${var.name}-frontend"
  retention_in_days = 7
  tags              = var.tags
}

# ------------------------------------------------------------------------------
# IAM Role for ECS Execution - allows ECS tasks to assume this role
# ------------------------------------------------------------------------------
resource "aws_iam_role" "execution_role" {
  name = "${var.name}-frontend-ecs-execution-role"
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
# Attach the AWS managed policy for ECS task execution to the execution role
# ------------------------------------------------------------------------------
resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role       = aws_iam_role.execution_role.name
  policy_arn = "arn:aws-us-gov:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ------------------------------------------------------------------------------
# IAM Role for ECS Task - role assumed by ECS tasks for access to AWS resources
# ------------------------------------------------------------------------------
resource "aws_iam_role" "ecs_task_execution" {
  name = "${var.name}-frontend-ecs-task-execution-role"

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
# Custom IAM Policy granting ECS task permissions to access S3, Cognito, CloudWatch Logs, SQS, and Secrets Manager
# ------------------------------------------------------------------------------
resource "aws_iam_policy" "ecs_task_access" {
  name        = "${var.name}-frontend-ecs-access-policy"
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
# Define ECS task definition using Fargate launch type with container definitions
# ------------------------------------------------------------------------------
resource "aws_ecs_task_definition" "this" {
  family                   = "${var.name}-frontend-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu    //"256"
  memory                   = var.memory //"512"
  execution_role_arn       = aws_iam_role.execution_role.arn
  task_role_arn            = aws_iam_role.ecs_task_execution.arn
  container_definitions = jsonencode([
    {
      name         = "frontend"
      image        = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${data.aws_region.current.id}.amazonaws.com/${var.repo_name}:latest"
      portMappings = [{ containerPort = 8080, hostPort = 8080 }]

      secrets = [
        {
          name      = "VITE_DOCUMENT_URL"
          valueFrom = "${var.env_secrets_arn}:VITE_DOCUMENT_URL::"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = "/ecs/${var.name}-frontend"
          awslogs-region        = "${data.aws_region.current.id}"
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
  tags = var.tags
}

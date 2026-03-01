# Application Infrastructure

This directory contains the Terraform configurations for deploying the project application infrastructure on AWS.

## Overview

The application infrastructure is organized into three main components:
- **Application Infrastructure**: Core application resources (ECS, ALB, RDS, etc.)
- **Application Network Infrastructure**: Network-specific resources for the application
- **Secrets Infrastructure**: Secure secrets management

## Directory Structure

```
app-infra/
├── Application-Infrastructure/     # Main application resources
├── Application-Network-Infrastructure/ # Network resources
└── Secrets-Infrastructure/         # Secrets management
```

## Components

### Application Infrastructure

Contains the core application resources:
- **ECS Clusters**: Container orchestration for backend and frontend services
- **Load Balancers**: ALB for external traffic, NLB for internal communication
- **Container Registries**: ECR repositories for Docker images
- **Storage**: S3 buckets for documents and assets
- **Secrets Management**: AWS Secrets Manager for sensitive data
- **SSL/TLS Certificates**: ACM certificates for HTTPS

### Application Network Infrastructure

Manages network-specific resources:
- **VPC Endpoints**: Secure AWS service communication
- **Security Groups**: Network access control
- **Route Tables**: Network routing configuration
- **Network ACLs**: Additional network security

### Secrets Infrastructure

Handles secure secrets management:
- **Secrets Manager**: Centralized secrets storage
- **IAM Roles**: Access control for secrets
- **KMS Keys**: Encryption for sensitive data

## Deployment Order

1. **Secrets Infrastructure**
2. **Application Network Infrastructure**
3. **Application Infrastructure**

## Usage

### Prerequisites

- AWS CLI configured with appropriate permissions
- Terraform >= 1.0
- Network infrastructure already deployed
- IPAM pools configured for CIDR allocation

### Development Environment

```bash
cd Application-Infrastructure
terraform init
terraform plan -var-file=dev-terraform.tfvars
terraform apply -var-file=dev-terraform.tfvars
```

### Production Environment

```bash
cd Application-Infrastructure
terraform init
terraform plan -var-file=prod-terraform.tfvars
terraform apply -var-file=prod-terraform.tfvars
```

## Configuration

### Environment Variables

Each environment has its own configuration file:
- `dev-terraform.tfvars`: Development environment settings
- `prod-terraform.tfvars`: Production environment settings

### Key Configuration Parameters

- **Environment**: Development or production
- **Region**: AWS region for deployment
- **VPC Configuration**: Network settings and CIDR ranges
- **Instance Types**: ECS task CPU and memory allocation
- **Scaling Parameters**: Auto-scaling configuration
- **Domain Names**: SSL certificate domains

## Security

- **Network Security**: VPC with private subnets and security groups
- **Encryption**: All data encrypted at rest and in transit
- **Access Control**: IAM roles with least privilege access
- **Secrets Management**: AWS Secrets Manager for sensitive data
- **SSL/TLS**: ACM certificates for HTTPS communication

## Monitoring

- **CloudWatch**: Application and infrastructure metrics
- **ECS Container Insights**: Container-level monitoring
- **ALB Access Logs**: Request logging and analysis
- **RDS Monitoring**: Database performance metrics

## Step-by-Step Deployment Guide

### 1. Secrets Infrastructure Deployment
1. **Configure Secrets Infrastructure:** This creates AWS Secrets Manager secrets for database credentials and application configurations.
2. **Update Environment Variables:** Ensure `[env]-terraform.tfvars` under `Secrets-Infrastructure` is populated with correct region, tags, and account identifiers.
3. **Configure Secrets Pipeline:** Update environment variables in `.github/workflows/secrets-pipeline.yml`.
4. **Deploy Secrets Infrastructure:** Commit and push changes, run the "Secrets Infrastructure Workflow" in GitHub Actions, and verify secrets creation in the AWS Console.
5. **Populate Secret Values:** Manually populate secrets like `DB_USERNAME`, `DB_PASSWORD`, `LOGGING_LEVEL`, etc. in the AWS Secrets Manager Console for both frontend (`profile`) and backend (`service`).

### 2. Application Infrastructure Deployment
1. **Overview:** This phase creates the core infrastructure including ECS services, Load Balancers, ECR repositories, and ECS Task Definitions.
2. **Setup ECS Task Definitions:** Update secrets references in `modules/ecs_task_definition_profile/main.tf` and `modules/ecs_task_definition_service/main.tf` using the secrets created previously.
3. **Update Main Configuration:** In `Application-Infrastructure/main.tf`, specify the app scaling parameters like `desired_count` or `container_port`.
4. **Update Environment Variables:** Ensure `[env]-terraform.tfvars` inside `Application-Infrastructure` has the correct `workload_vpc_id` and secret ARNs.
5. **Configure CI/CD Pipelines:** Update environment variables in `.github/workflows/app-infra-pipeline.yml` for automated infrastructure deployment.
6. **Deploy Strategy:**
   - Temporarily comment out ECS service modules in `main.tf`.
   - Run the pipeline to deploy supporting components (Load Balancers, Security Groups etc.).
   - Uncomment the ECS service modules and redeploy to instantiate the ECS Services.

### 3. Application Workflow & Deployment
1. **Frontend Setup:** Navigate to `.github/workflows/profile-app-deploy.yml` and configure repository specifics.
2. **Backend Setup:** Navigate to `.github/workflows/service-app-deploy.yml` and configure accordingly.
3. **Deploy the Apps:** From GitHub Actions, run both workflows depending on the branch triggered (e.g., `main` or `dev`).
4. **Monitor:** Monitor deployments through the Pipeline output and Amazon ECS console. Ensure targets are registering healthily in their target groups.
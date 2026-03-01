# Terraform Modules

This directory contains reusable Terraform modules for the project infrastructure. These modules are designed to be modular, configurable, and follow AWS best practices.

## Overview

The modules are organized into two main categories:
- **Application Modules**: Modules specific to application infrastructure (ECS, ALB, S3, etc.)
- **Infrastructure Modules**: Modules for core infrastructure components (VPC, networking, etc.)

## Directory Structure

```
modules/
├── application/           # Application-specific modules
│   ├── acm/              # SSL/TLS certificates
│   ├── alb/              # Application Load Balancer
│   ├── alb_target_group/ # ALB target groups
│   ├── codebuild_migrate/ # Database migration builds
│   ├── ecr/              # Container registries
│   ├── ecs_cluster/      # ECS clusters
│   ├── ecs_service/      # ECS services
│   ├── ecs_sg/           # ECS security groups
│   ├── ecs_task_definition_backend/ # Backend task definitions
│   ├── ecs_task_definition_frontend/ # Frontend task definitions
│   ├── nlb/              # Network Load Balancer
│   ├── nlb_sg/           # NLB security groups
│   ├── nlb_target_group/ # NLB target groups
│   ├── s3_bucket/        # S3 buckets with policies
│   ├── s3_bucket_access_logs/ # S3 access logging
│   └── secrets_manager/  # Secrets management
└── infrastructure/       # Core infrastructure modules
    ├── ipam/             # IP Address Management
    ├── tgw_inspection/   # Transit Gateway inspection
    ├── tgw_inspection_propagation/ # TGW route propagation
    ├── tgw_inspection_routes/ # TGW route tables
    ├── tgw_spoke/        # Transit Gateway spoke attachments
    ├── vpc_endpoints/    # VPC endpoints
    ├── vpc_inspection/   # VPC inspection
    ├── vpc_spoke/        # VPC spoke networks
    └── vpc_spoke_endpoints/ # VPC spoke endpoints
```

## Application Modules

### ACM Module (`application/acm/`)

Creates and manages SSL/TLS certificates using AWS Certificate Manager.

**Key Features:**
- DNS validation for certificates
- EC prime256v1 key algorithm
- Automatic certificate renewal
- Proper lifecycle management

### ALB Module (`application/alb/`)

Creates Application Load Balancers with security groups and listeners.

**Key Features:**
- HTTP to HTTPS redirect
- SSL/TLS termination
- Access logging to S3
- Security group configuration

### ECR Module (`application/ecr/`)

Creates Elastic Container Registry repositories for Docker images.

**Key Features:**
- Image vulnerability scanning
- Mutable image tags
- Private registry access
- Resource tagging

### ECS Cluster Module (`application/ecs_cluster/`)

Creates ECS clusters with Container Insights enabled.

**Key Features:**
- Container Insights monitoring
- Service type differentiation
- Multi-AZ deployment
- Resource tagging

### S3 Bucket Module (`application/s3_bucket/`)

Creates S3 buckets with comprehensive security and logging.

**Key Features:**
- Server-side encryption
- Versioning enabled
- Public access blocking
- Access logging
- Custom bucket policies

## Infrastructure Modules

### VPC Spoke Module (`infrastructure/vpc_spoke/`)

Creates VPC spoke networks with IPAM integration.

**Key Features:**
- IPAM-managed CIDR allocation
- Multi-AZ subnet deployment
- Automatic CIDR calculation
- Route table management

### Transit Gateway Spoke Module (`infrastructure/tgw_spoke/`)

Creates Transit Gateway attachments for VPC connectivity.

**Key Features:**
- TGW attachment creation
- Route table associations
- Multi-AZ deployment
- Resource tagging

### IPAM Module (`infrastructure/ipam/`)

Manages IP Address Management for centralized CIDR allocation.

**Key Features:**
- Regional and global scopes
- IP address pools
- CIDR allocation management
- Resource organization
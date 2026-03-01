# CloudFormation Templates for IAM Roles

This directory contains AWS CloudFormation templates for creating and managing IAM roles and cross-account access for the project infrastructure.

## Overview

These CloudFormation templates provide:

- Cross-account IAM roles for infrastructure management
- Application-specific IAM roles and policies
- DevOps and CI/CD pipeline roles
- Network account resource management
- GitHub OIDC provider for secure deployments

## Directory Structure

```
roles-cf-templates/
├── app-account-resources.yaml      # Application account IAM resources
├── Cross-Account-Roles.yaml        # Cross-account role definitions
├── devops-resources.yaml           # DevOps and CI/CD resources
├── github-oidc-provider.yml        # GitHub OIDC provider setup
└── network-account-resources.yaml  # Network account IAM resources
```

## Templates

### Application Account Resources (`app-account-resources.yaml`)

Creates IAM roles and policies specific to the application account.

**Resources Created:**

- ECS Task Execution Role
- ECS Task Role
- CodeBuild Service Role
- S3 Access Roles

**Key Features:**

- Least privilege access policies
- Service-specific permissions
- Resource-based permissions
- Proper tagging and naming

### Cross-Account Roles (`Cross-Account-Roles.yaml`)

Defines IAM roles for cross-account access and management.

**Resources Created:**

- Cross-account assume roles
- Trust relationships
- Permission boundaries
- Role policies

**Key Features:**

- Secure cross-account access
- Temporary credentials
- Audit logging
- Access control policies

### DevOps Resources (`devops-resources.yaml`)

Creates IAM roles and policies for DevOps and CI/CD operations.

**Resources Created:**

- CI/CD Pipeline Roles
- Deployment Roles

**Key Features:**

- Automated deployment permissions
- Infrastructure management access

### GitHub OIDC Provider (`github-oidc-provider.yml`)

Sets up GitHub OIDC provider for secure GitHub Actions deployments.

**Resources Created:**

- OIDC Identity Provider
- IAM Roles for GitHub Actions
- Trust relationships
- Permission policies

**Key Features:**

- Secure GitHub Actions integration
- No long-term credentials
- Temporary access tokens
- Repository-specific permissions

### Network Account Resources (`network-account-resources.yaml`)

Creates IAM roles and policies for network account management.

**Resources Created:**

- Network Management Roles

**Key Features:**

- Network infrastructure management

## Step-by-Step Deployment Guide

### 1. GitHub OIDC Provider Configuration
1. **Deploy OIDC CloudFormation Stack (if needed)**
   - Check if GitHub OIDC providers already exist in the DevOps, Application, and Network accounts.
   - If not, deploy github-oidc-provider.yml. This creates the trust relationship between GitHub Actions and AWS IAM roles for secure deployments without storing AWS credentials.

### 2. Deploy CloudFormation Stacks
1. **DevOps Account Stack**
   - Navigate to AWS CloudFormation console in the DevOps account.
   - Create stack using devops-resources.yml.
   - Provide necessary parameters: AppName, Branch, InfraRepoName, Env, DevOpsAccountId, NetworkAccountId, AppAccountId.
2. **Application Account Stack**
   - Navigate to AWS CloudFormation console in the Application account.
   - Create stack using pp-account-resources.yml.
   - Provide parameters: AppName, Branch, Env, ProfileRepoName, ServiceRepoName, DevOpsAccountId, AppAccountId.
3. **Network Account Stack**
   - Navigate to AWS CloudFormation console in the Network account.
   - Create stack using 
etwork-account-resources.yml.
   - Provide parameters: AppName, Env, DevOpsAccountId.

# Enterprise AWS ECS Platform with Fully Automated CI/CD Pipelines

![Terraform](https://img.shields.io/badge/Terraform-1.0+-623CE4.svg?style=flat-square&logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Gov%20Cloud-FF9900.svg?style=flat-square&logo=amazon-aws)
![ECS](https://img.shields.io/badge/AWS_ECS-Fargate-FF9900.svg?style=flat-square&logo=amazon-aws)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF.svg?style=flat-square&logo=github-actions)

This repository contains the complete Infrastructure as Code (IaC) implementation for a robust, containerized application platform architected specifically for **AWS GovCloud**. The primary focus of this project is the fully automated deployment lifecycle of an **Amazon ECS** application suite within a highly regulated GovCloud compliance boundary, utilizing **GitHub Actions** pipelines, **AWS CodeBuild** for automated database migrations, and **AWS Secrets Manager** for secure configurations.

> **Note:** While this project employs a segmented hub-and-spoke networking architecture for maximum security and compliance, the networking stack itself is highly modular. If you are specifically interested in deep networking insights, I have a separate dedicated networking portfolio project.

## 🚀 Key Highlights & Architectural Focus
- **AWS GovCloud Native:** Engineered strictly for the stringent compliance, data isolation, and security constraints governing AWS GovCloud environments.
- **AWS ECS (Elastic Container Service):** Deploys backend and frontend services on Fargate, completely serverless with automated scaling, load balancing, and health checks.
- **CodeBuild Migrations:** Specialized Terraform module to orchestrate zero-downtime database migrations safely using AWS CodeBuild integrated into the deployment pipeline.
- **Fully Automated CI/CD Pipelines:** Complete GitOps approach through GitHub Actions. Workflows automate Terraform plan/apply operations, container image builds, ECR pushes, and ECS rolling updates.
- **Seamless Secrets Management:** Tightly coupled AWS Secrets Manager configuration to ensure no plaintext secrets are visible in Terraform state or tasks.

## 🗂️ Repository Structure

```text
├── app-infra/                   # Application deployment infrastructure (ECS, LBs, Secrets)
│   ├── Application-Infrastructure/     # App tier configurations (Fargate, logging)
│   ├── Application-Network-Infrastructure/ # App-specific traffic rules and ALB/NLB
│   └── Secrets-Infrastructure/         # Dedicated secrets management tier
├── modules/                     # Reusable Terraform Modules (IaC building blocks)
│   ├── application/            # ECS, ALB, CodeBuild Migrate, ECR
│   └── infrastructure/         # VPC Endpoints, IPAM, TGW (Hub/Spoke networking logic)
├── network-infra/              # Foundation Network code (VPCs, Transit Gateway, Inspection)
└── roles-cf-templates/         # CloudFormation templates for CI/CD IAM bootstrap via OIDC
```

## 🏗️ Architecture Diagrams

### Application Architecture
![Application Architecture](./dev-ecs-architecture-diagram.png)

### CI/CD Deployment Pipelines
**Frontend Pipeline:**
![Frontend Pipeline](./frontend-app-pipeline.png)

**Backend Pipeline:**
![Backend Pipeline](./backend-app-pipeline.png)

### Networking Architecture
*Provides a high-level view of the Hub-Spoke foundation supporting the ECS containers.*
![Networking Architecture](./network-architecture.png)

## 📋 Deployment Strategy
The platform utilizes a staged Infrastructure as Code deployment flow:
1. **OIDC & IAM Roles Bootstrap:** Deploys foundational `.yaml` CloudFormation templates in `roles-cf-templates/` to securely authorize GitHub Actions cross-account.
2. **Network Foundation:** Shared Hub, Dev, and Prod networking environments deployed via `network-infra/`.
3. **Secrets Tier:** Provisions AWS Secrets Manager stores mapped per logical service in `app-infra/Secrets-Infrastructure/`.
4. **App Network Tier:** Stands up Application (ALB) and Network (NLB) load balancers with respective ACM certificates in `app-infra/Application-Network-Infrastructure/`.
5. **ECS App Tier:** Deploys ECS Fargate task definitions, CodeBuild migration environments, and links all network/secret resources in `app-infra/Application-Infrastructure/`.

Detailed step-by-step implementation guides can be found within the `README.md` of each respective sub-directory (`app-infra/`, `network-infra/`, etc).

## 🛡️ Security Posture
- Completely password-less CI/CD using GitHub OpenID Connect (OIDC).
- Application containers run strictly in private subnets; public access flows exclusively through WAF-enabled Application Load Balancers.
- Intra-service communication leverages internal Network Load Balancers (NLBs) and Private VPC endpoints for optimal transit routing and data-plane security.

## 🛠️ Technology Stack
- **IaC Tooling:** Terraform, AWS CloudFormation (for initial GitOps bootstrap).
- **Compute:** AWS ECS (Fargate), AWS CodeBuild.
- **Network & Access:** AWS ALB/NLB, AWS Transit Gateway, AWS VPC.
- **Security & Secrets:** AWS Secrets Manager, IAM OIDC, AWS KMS.
- **Pipelines:** GitHub Actions natively integrated via OIDC.

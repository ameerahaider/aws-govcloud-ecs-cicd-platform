# Network Infrastructure

This directory contains the Terraform configurations for deploying the network infrastructure that supports the project application.

## Overview

The network infrastructure provides a secure, scalable, and highly available network foundation using AWS Transit Gateway for hub-and-spoke architecture with centralized inspection and routing.

## Directory Structure

```
network-infra/
├── dev/                    # Development environment networking
│   └── Infrastructure/
├── networking/             # Shared networking components
│   └── Infrastructure/
└── prod/                   # Production environment networking
    └── Infrastructure/
```

### Key Components

- **Transit Gateway**: Central hub for VPC connectivity
- **Inspection VPC**: Network security and traffic inspection
- **Spoke VPCs**: Application and database VPCs
- **IPAM**: Centralized IP address management
- **VPC Endpoints**: Secure AWS service communication

## Environments

### Development Environment (`dev/`)

- **Purpose**: Development and testing
- **Security**: Standard security measures
- **Cost**: Optimized for cost efficiency

### Production Environment (`prod/`)

- **Purpose**: Production workloads
- **Security**: Enhanced security with inspection
- **Availability**: Multi-AZ deployment with redundancy

### Shared Networking (`networking/`)

- **Purpose**: Common network components
- **Components**: Transit Gateway, IPAM, shared services
- **Access**: Used by all environments

## Components

### Transit Gateway

- **Hub**: Central connectivity point for all VPCs
- **Routing**: Centralized route management
- **Peering**: Cross-region and cross-account connectivity
- **Multicast**: Support for multicast traffic

### Inspection VPC

- **Security**: Network security and traffic inspection
- **Components**: Firewall appliances, IDS/IPS
- **Traffic Flow**: All inter-VPC traffic routed through inspection
- **Monitoring**: Comprehensive traffic monitoring and logging

### IPAM (IP Address Management)

- **Centralized Management**: Unified IP address allocation
- **Scopes**: Regional and global IP address scopes
- **Pools**: Predefined IP address pools for different environments
- **Allocation**: Automatic CIDR allocation for VPCs

### VPC Endpoints

- **AWS Services**: Secure access to AWS services
- **Private Connectivity**: Traffic stays within AWS network
- **Security**: Enhanced security with VPC endpoint policies
- **Performance**: Improved latency and bandwidth

## Deployment Order

1. **Shared Networking** (`networking/`)
   - Transit Gateway
   - IPAM configuration
   - Shared services

2. **Environment-Specific** (`dev/` or `prod/`)
   - VPC creation with IPAM allocation
   - Subnet configuration
   - Transit Gateway attachments
   - Route table configuration

3. **Inspection Setup** (if applicable)
   - Inspection VPC
   - Firewall appliances
   - Traffic routing rules

## Usage

### Prerequisites

- AWS CLI configured with appropriate permissions
- Terraform >= 1.0
- Sufficient IP address space for planned CIDR blocks
- Understanding of hub-and-spoke network architecture

### Development Environment

```bash
cd dev/Infrastructure
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

### Production Environment

```bash
cd prod/Infrastructure
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

### Shared Networking

```bash
cd networking/Infrastructure
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

## Security

### Network Security

- **VPC Isolation**: Separate VPCs for different environments
- **Security Groups**: Granular access control
- **Network ACLs**: Additional network layer security
- **VPC Endpoints**: Secure AWS service access

### Traffic Inspection

- **Firewall Appliances**: Next-generation firewall capabilities
- **IDS/IPS**: Intrusion detection and prevention
- **Traffic Monitoring**: Comprehensive logging and analysis
- **Threat Intelligence**: Integration with threat feeds

### Access Control

- **IAM Roles**: Least privilege access
- **VPC Endpoint Policies**: Service-specific access control
- **Transit Gateway Route Tables**: Traffic routing control
- **Security Group Rules**: Network-level access control

## Monitoring

### Network Monitoring

- **VPC Flow Logs**: Network traffic analysis
- **Transit Gateway Metrics**: Connectivity monitoring
- **CloudWatch**: Infrastructure metrics
- **VPC Endpoint Monitoring**: Service access monitoring

### Security Monitoring

- **Firewall Logs**: Security event monitoring
- **IDS/IPS Alerts**: Threat detection
- **Traffic Analysis**: Anomaly detection
- **Compliance Reporting**: Security compliance monitoring

## Cost Optimization

### Network Costs

- **Transit Gateway**: Pay per attachment and data processing
- **VPC Endpoints**: Pay per endpoint and data processing
- **IPAM**: No additional cost for IP address management
- **Data Transfer**: Optimize traffic patterns to minimize costs

### Optimization Strategies

- **Traffic Patterns**: Optimize inter-VPC traffic routing
- **Endpoint Usage**: Use VPC endpoints strategically
- **CIDR Planning**: Efficient IP address allocation
- **Resource Sharing**: Share common network components

## Step-by-Step Deployment Guide

### 1. Network Infrastructure Deployment
1. **Network Components:** This deployment creates networking components like Application Load Balancers and SSL certificates.
2. **Setup SSL Validation:** Navigate to AWS Certificate Manager (ACM) logically configured for the app, and set up a DNS validation with CNAME records via your DNS provider. 
3. **Configure the Network Flow:** Update `main.tf` in `Application-Network-Infrastructure` properly evaluating `certificate_domain`, `health_check_matcher`, and `idle_timeout` properties.
4. **Update Environment Variables:** Ensure `[env]-terraform.tfvars` inside `Application-Network-Infrastructure` handles correct VPC mappings such as `vpc_id` and `public_subnet_ids`.
5. **Configure CI/CD Pipeline:** Edit `.github/workflows/network-infra-pipeline.yml` specifying the required environments like Region and GitHub Username.
6. **Alias Resolution:** As the ALB stands up, point it dynamically utilizing the DNS Provider configuration with an A Record to manage routing natively into AWS network resources.
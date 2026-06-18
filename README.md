# AWS Infrastructure - Terraform Project

This repository contains Terraform infrastructure-as-code for deploying a containerized application on AWS using ECS Fargate with supporting networking, database and load balancing components.

## Table of Contents

- [Overview](#overview)
- [Assumptions](#assumptions)
- [Architecture](#architecture)
- [Project Structure](#project-structure)
- [Module Dependencies](#module-dependencies)
- [How to Run Terraform Commands](#how-to-run-terraform-commands)


## Overview

This infrastructure deploys a highly available, multi-tier application architecture on AWS with the following key features:

- **Multi-AZ deployment** across 2 availability zones
- **ECS Fargate** for containerized application hosting
- **Application Load Balancer** for traffic distribution
- **RDS PostgreSQL** with Multi-AZ and read replica
- **VPC networking** with public, web, and database subnet tiers
- **Security groups** with least-privilege access controls
- **KMS encryption** for data at rest
- **S3 backend** for Terraform state with DynamoDB locking

## Architecture

<img width="761" height="341" alt="arenko-test" src="https://github.com/user-attachments/assets/16726a3f-a5de-4091-bfb8-16c6b2793d38" />


## Assumptions

This project assumes the following infrastructure components are **already configured** and available:


1. **ACM Certificates**
   - SSL/TLS certificates are provisioned in AWS Certificate Manager
   - Certificates are validated and ready for use with ALB
   - Certificate ARNs are available for configuration

2. **Terraform State Backend**
   - S3 bucket for Terraform state storage is pre-created
   - DynamoDB table for state locking is pre-created

3. **AWS Secrets**
   - Secrets are pre-created and populated with necessary values


## Project Structure

```
.
├── README.md                          # This file
├── .gitignore                         # Git ignore patterns
├── networking/                        # VPC, Subnets, Routing
├── security-groups/                   # Security Group Definitions
├── load-balancer/                     # Application Load Balancer
├── ecs/                               # ECS Cluster and Services
├── database/                          # RDS PostgreSQL
└── s3/                                # S3 Buckets
```

## Module Dependencies

The modules must be deployed in the following order due to dependencies:

```
1. networking/          (No dependencies)
   └─> Creates: VPC, Subnets, IGW, NAT Gateways, Route Tables

2. security-groups/     (Depends on: networking)
   └─> Creates: Security Groups for ALB, ECS, RDS

3. load-balancer/       (Depends on: networking, security-groups)
   └─> Creates: ALB, Target Groups, Listeners

4. database/            (Depends on: networking, security-groups)
   └─> Creates: RDS Instance, Read Replica, KMS Key

5. ecs/                 (Depends on: networking, security-groups, load-balancer)
   └─> Creates: ECS Cluster, Service, Tasks, Auto-scaling

6. s3/                  (No dependencies - can be deployed anytime)
   └─> Creates: Application S3 buckets
```


## How to Run Terraform Commands

Each module is deployed independently using environment-specific configuration files. Follow these steps for each module in the dependency order.

### General Workflow

For each module (e.g., `networking`, `security-groups`, etc.):

#### 1. Initialize Terraform

Navigate to the module directory and initialize with the environment-specific backend configuration:

```bash
cd <module-directory>

# For test environment
terraform init -backend-config=vars/test/backend.config

# For prod environment
terraform init -backend-config=vars/prod/backend.config
```

#### 2. Plan Changes

Review the planned changes before applying:

```bash
# For test environment
terraform plan -var-file=vars/test/vars.tfvars

# For prod environment
terraform plan -var-file=vars/prod/vars.tfvars
```

#### 3. Apply Changes

Apply the infrastructure changes:

```bash
# For test environment
terraform apply -var-file=vars/test/vars.tfvars

# For prod environment
terraform apply -var-file=vars/prod/vars.tfvars
```

#### 4. Destroy Resources (if needed)

To tear down the infrastructure:

```bash
# For test environment
terraform destroy -var-file=vars/test/vars.tfvars

# For prod environment
terraform destroy -var-file=vars/prod/vars.tfvars
```


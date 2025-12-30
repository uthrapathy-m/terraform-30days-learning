# Day 1: Introduction to Terraform and Infrastructure as Code (IaC)

## 📋 Table of Contents

1. [Overview](#overview)
2. [Learning Objectives](#learning-objectives)
3. [Prerequisites](#prerequisites)
4. [What is Infrastructure as Code (IaC)?](#what-is-infrastructure-as-code-iac)
5. [Available IaC Tools](#available-iac-tools)
6. [The Problem: Manual Infrastructure Provisioning](#the-problem-manual-infrastructure-provisioning)
7. [The Solution: Terraform Automation](#the-solution-terraform-automation)
8. [How Terraform Works](#how-terraform-works)
9. [Terraform Installation and Setup](#terraform-installation-and-setup)
10. [Course Resources](#course-resources)
11. [Next Steps](#next-steps)

---

## Overview

This lecture introduces the fundamental concepts of Infrastructure as Code (IaC) and Terraform, explaining why automated infrastructure management is essential for modern cloud operations. The session covers the challenges of manual provisioning, the benefits of automation, and provides hands-on setup instructions for Terraform.

**Video Duration**: ~20 minutes  
**Hands-on Component**: Terraform installation and VS Code setup

---

## Learning Objectives

By the end of this session, you will be able to:

- ✅ Define Infrastructure as Code (IaC) and explain its core principles
- ✅ Identify the key challenges of manual infrastructure provisioning
- ✅ Understand why Terraform is the preferred IaC tool
- ✅ Explain how Terraform interacts with cloud providers (AWS APIs)
- ✅ Install and configure Terraform on your local machine
- ✅ Set up your development environment (VS Code, extensions, aliases)
- ✅ Run basic Terraform commands

---

## Prerequisites

### Required Knowledge
- **AWS Fundamentals**: Understanding of basic AWS services (EC2, VPC, S3, etc.)
- **Linux Basics**: Command line navigation and basic shell commands
- **Version Control**: Basic Git/GitHub knowledge
- **Configuration Files**: Familiarity with YAML and JSON formats

### Required Tools
- Visual Studio Code (or preferred IDE)
- Git installed and configured
- AWS account (for future hands-on exercises)
- Terminal/Command line access

### Optional But Helpful
- Shell scripting basics
- Understanding of CI/CD concepts
- Experience with cloud console management

> ⚠️ **Note**: Nothing advanced is required—just fundamental knowledge of these concepts.

---

## What is Infrastructure as Code (IaC)?

### Definition

**Infrastructure as Code (IaC)** is the practice of managing and provisioning infrastructure through machine-readable definition files rather than manual processes or interactive configuration tools.

### Core Concept

In simple terms: **Writing code to provision your infrastructure**

Instead of clicking through cloud consoles to create resources, you write code that defines:
- Servers (EC2 instances, Virtual Machines)
- Networking components (VPCs, Subnets, Load Balancers)
- Storage resources (S3 buckets, EBS volumes)
- Security configurations (Firewall rules, IAM policies)
- Databases (RDS, DynamoDB)
- And much more...

### Simple Example

```python
# Conceptual example (not actual Terraform syntax)
from servers import EC2
from networking import VPC

# Define infrastructure in code
my_server = EC2(
    instance_type="t2.micro",
    ami="ubuntu-20.04"
)
```

### Key Characteristics

1. **Declarative Approach**: You describe *what* you want, not *how* to create it
2. **Version Controlled**: Infrastructure changes tracked in Git
3. **Repeatable**: Same code creates identical environments
4. **Auditable**: Full history of who changed what and when

---

## Available IaC Tools

### Universal IaC Tools (Multi-Cloud)

These tools work across multiple cloud providers:

#### 1. **Terraform** ⭐ (Our Focus)
- **Provider**: HashiCorp
- **Why We Choose It**: 
  - Most popular and widely adopted
  - Works with AWS, Azure, GCP, and 100+ providers
  - Large community and extensive documentation
  - Industry standard for DevOps roles

#### 2. **Pulumi**
- **Provider**: Pulumi Corporation
- **Language**: Use real programming languages (Python, TypeScript, Go)
- **Use Case**: When you prefer traditional programming over configuration syntax

### Cloud-Native IaC Tools (Vendor Lock-in)

These tools are specific to individual cloud providers:

#### AWS-Specific Tools
- **CloudFormation**: JSON/YAML templates for AWS resources
- **CDK (Cloud Development Kit)**: Write infrastructure in programming languages
- **SAM (Serverless Application Model)**: Specifically for serverless applications

#### Azure-Specific Tools
- **ARM Templates**: Azure Resource Manager templates
- **Bicep**: Simplified syntax for ARM templates

#### GCP-Specific Tools
- **Deployment Manager**: Google Cloud's native IaC tool
- **Config Controller/Connector**: Kubernetes-based infrastructure management

### Tool Selection Philosophy

> 💡 **Best Practice**: Start with a universal tool (Terraform) that works across multiple cloud providers rather than learning provider-specific tools. This maximizes career flexibility and infrastructure portability.

---

## The Problem: Manual Infrastructure Provisioning

### Sample Architecture: Three-Tier Application

Let's understand the scale of manual provisioning challenges through a common enterprise architecture pattern.

[SCREENSHOT: Three-tier architecture diagram showing Web Tier, App Tier, and Database Tier]

#### Architecture Components

**Web Tier (Public-Facing)**
- Multiple EC2 instances
- External-facing Application Load Balancer (ALB)
- Auto Scaling Group
- CloudFront CDN
- Route 53 DNS with health checks

**Application Tier (Internal)**
- Multiple EC2 instances for backend services
- Internal Application Load Balancer
- Auto Scaling Group
- Private subnets

**Database Tier**
- RDS Master database
- RDS Read Replica (Slave)
- Private subnets
- Database security groups

**Supporting Infrastructure**
- VPC with multiple subnets
- Security groups and NACLs
- IAM roles and policies
- EBS volumes for storage

### Time Calculation: Single Environment

**Estimated Time to Provision Manually**: ~2 hours

This includes:
- Creating VPC and networking (20 min)
- Configuring security groups (15 min)
- Launching EC2 instances (20 min)
- Setting up load balancers (20 min)
- Provisioning databases (RDS takes significant time - 30 min)
- Configuring auto-scaling (15 min)
- Setting up Route 53 and CloudFront (20 min)

> ⏰ **Initial Thought**: "2 hours isn't too bad, right?"

### The Enterprise Reality

#### Multiple Environments Per Application

Modern enterprises don't deploy to a single environment. They maintain:

1. **Development (Dev)**: For active development work
2. **System Integration Testing (SIT)**: Integration testing environment
3. **Performance Testing (Perf)**: Load and performance validation
4. **Disaster Recovery (DR)**: Failover environment
5. **Staging/Pre-Production (Pre-Prod)**: Production replica for final testing
6. **Production (Prod)**: Live customer-facing environment

**New Time Calculation**: 2 hours × 6 environments = **12 hours per application**

[SCREENSHOT: Diagram showing 6 different environments for a single application]

#### Multiple Applications Per Organization

Enterprise organizations run on hundreds or thousands of applications:

- E-commerce platform
- Customer relationship management (CRM)
- Enterprise resource planning (ERP)
- Internal tools and dashboards
- Microservices architectures (dozens of services)
- Data processing pipelines
- Analytics platforms

**Calculation**: 12 hours × 100 applications = **1,200 hours** = **150 working days** = **~7 months of full-time work**

> 🚨 **Reality Check**: This assumes no mistakes, no rework, and continuous manual provisioning. The actual time would be significantly higher.

### Critical Challenges of Manual Provisioning

#### 1. **Time Consumption**
- **Problem**: Infra teams spend 12+ hours per application just creating environments
- **Impact**: Development teams sit idle waiting for infrastructure
- **Consequence**: Massive delays in product delivery and feature releases
- **Real Cost**: If an infra engineer costs $100K/year, you'd need dozens of engineers just for provisioning

#### 2. **Resource Inefficiency**
- **Problem**: Large teams required just to create and maintain infrastructure
- **Impact**: Engineers performing repetitive, manual tasks instead of strategic work
- **Consequence**: Poor utilization of skilled professionals
- **Example**: A team of 50 people spending entire days clicking through consoles

#### 3. **High Financial Cost**
- **Problem**: More people needed = higher salary expenses
- **Problem**: Infrastructure often left running 24/7 due to recreation difficulty
- **Impact**: Unnecessary cloud costs for non-production environments
- **Calculation Example**: 
  - Non-prod environments running 24/7: $10K/month
  - If destroyed nightly and recreated: $2K/month (only 8 business hours/day)
  - Savings: $8K/month = $96K/year per application

#### 4. **Human Error**
- **Problem**: Manual processes are error-prone
- **Examples**:
  - Wrong database host configured → Application downtime
  - Incorrect security group rules → Security vulnerabilities
  - Missing environment variables → Application failures
  - Typos in configuration values → Hours of troubleshooting
- **Impact**: Incidents, outages, and lengthy debugging sessions

#### 5. **Security Vulnerabilities**
- **Problem**: Easy to miss security best practices during manual setup
- **Examples**:
  - Forgot to enable encryption at rest
  - Left default passwords unchanged
  - Didn't restrict security group rules properly
  - Missed applying security patches
- **Consequence**: Potential data breaches and compliance violations

#### 6. **Inconsistency Across Environments**
- **Problem**: Different people provision different environments differently
- **Classic Issue**: "It works on my machine!" / "It works in dev but not in prod"
- **Root Cause**: Environments aren't identical
  - Different library versions installed
  - Different configuration values
  - Different dependencies
  - Missing components in some environments
- **Impact**: 
  - Code that works in dev fails in production
  - Difficult to reproduce bugs
  - Increased debugging time
  - Loss of confidence in testing

#### 7. **No Audit Trail**
- **Problem**: No record of who changed what and when
- **Scenario**: Something breaks in production
  - Who made changes last?
  - What exactly was changed?
  - When was it changed?
  - How can we revert it?
- **Impact**: Blame games, difficult troubleshooting, no accountability

#### 8. **Dependency Bottlenecks**
- **Problem**: All teams dependent on infrastructure team
- **Scenario**:
  - Developers wait for infra team to create dev environment
  - QA team waits for test environment provisioning
  - Security team waits for compliance environment
- **Impact**: 
  - Teams sitting idle
  - Parallel work impossible
  - Slower time-to-market
  - Frustrated teams

### Why Traditional Approach Fails at Scale

The fundamental problem: **Manual processes don't scale**

- ✅ Works for: 1-2 applications, single environment
- ❌ Fails for: Enterprise with hundreds of apps and multiple environments
- 🎯 **Conclusion**: Cloud's promise of agility is lost if infrastructure provisioning is manual

> 💭 **Key Insight**: If you're putting in this much manual effort, you're not truly leveraging the cloud's benefits. The cloud is meant to enable speed, not create operational bottlenecks.

---

## The Solution: Terraform Automation

### How Terraform Solves These Problems

Instead of manually provisioning infrastructure, the approach changes completely:

**Traditional Approach**:
```
Manual Console Clicks → 2 hours → One Environment
```

**Terraform Approach**:
```
Write Terraform Config Once → Execute Multiple Times → Hundreds of Identical Environments
```

[SCREENSHOT: Diagram comparing manual provisioning workflow vs Terraform automated workflow]

### The Terraform Workflow

#### Step 1: Write Once
- DevOps/Cloud/Infrastructure team writes Terraform configuration files (.tf files)
- Written once for the entire architecture
- Time investment: 2-4 hours (one-time cost)

#### Step 2: Deploy Many
- Use the same configuration to create multiple environments
- Execute Terraform commands to provision:
  - Development environment
  - Testing environment
  - Staging environment
  - Production environment
  - Disaster recovery environment
- Each environment: 5-10 minutes to provision

#### Step 3: Maintain Easily
- Updates and security patches applied by modifying the Terraform code
- Same changes automatically applied across all environments
- Version controlled in Git for full audit trail

#### Step 4: Destroy When Not Needed
- Non-production environments can be destroyed end-of-day to save costs
- Recreated next morning in minutes
- Massive cost savings on cloud resources

### Key Benefits of Terraform

#### 1. **Massive Time Savings** ⏰

**Before Terraform**:
- 12 hours per app × 6 environments = 72 hours
- 100 apps = 7,200 hours of manual work

**After Terraform**:
- Write config once: 4 hours
- Deploy 600 environments (100 apps × 6 envs): 100 hours automated execution
- Human time: 4 hours of writing + monitoring
- **Time Saved**: 7,096 hours = 886 working days

#### 2. **Consistent Environments** 🔄

**Problem Solved**: "It works on my machine"

**How**: 
- Same Terraform code creates all environments
- Guaranteed identical infrastructure
- Same versions, same configurations, same setup
- Dev exactly matches staging exactly matches prod

**Result**:
- Code that works in dev will work in prod
- Predictable deployments
- Easier bug reproduction
- Confident testing

#### 3. **DRY Principle** 📝

**DRY = Don't Repeat Yourself**

**Implementation**:
- Write infrastructure code once
- Reuse with different parameters for each environment
- Create custom modules for repeated patterns
- Share modules across teams

**Example**:
```hcl
# Write once
module "three_tier_app" {
  source = "./modules/three-tier"
  environment = var.environment
  app_name = var.app_name
}

# Deploy many times
environment = "dev"    # Creates dev environment
environment = "staging" # Creates staging environment
environment = "prod"    # Creates prod environment
```

#### 4. **Version Control Integration** 📚

**Every change tracked in Git**:
- Who made the change?
- When was it made?
- What exactly changed?
- Why was it changed? (commit message)
- Can we revert it? (Yes, with Git)

**Benefits**:
- Full audit trail
- Code review process for infrastructure changes
- Rollback capability
- Blame-free troubleshooting

[SCREENSHOT: GitHub repository showing Terraform commits with timestamps and authors]

#### 5. **Resource Optimization** 💰

**Cost Savings**:
- Fewer people needed for infrastructure management
- Non-prod environments destroyed when not in use
- Automated provisioning = less idle time for dev teams
- Infrastructure engineers focus on strategic work, not repetitive tasks

**Example Cost Analysis**:
- 50 engineers doing manual provisioning: $5M/year
- 5 engineers managing Terraform: $500K/year
- **Savings**: $4.5M/year in personnel costs alone

**Cloud Cost Savings**:
- Non-prod running 24/7: $10K/month
- Non-prod with nightly destroy: $2K/month
- Per app savings: $96K/year
- 100 apps: $9.6M/year saved

#### 6. **Reduced Human Error** ✅

**How Terraform Prevents Errors**:
- Code review process catches mistakes before deployment
- Automated validation (terraform validate)
- Dry run capability (terraform plan) shows changes before applying
- Consistent execution (no manual clicking)
- Reusable, tested code

**Impact**:
- Fewer production incidents
- Less downtime
- Faster issue resolution
- Higher reliability

#### 7. **Enhanced Security** 🔒

**Security Benefits**:
- Security best practices coded once, applied everywhere
- No missed configurations
- Consistent encryption policies
- Proper security group rules enforced
- Automated compliance checks possible
- Security patches applied uniformly

**Example**:
```hcl
# Encryption enabled by default in code
resource "aws_s3_bucket" "app_data" {
  bucket = "my-app-data"
  
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }
}
```

#### 8. **Team Empowerment** 🚀

**Breaking Bottlenecks**:
- Dev teams can provision their own environments (with approval)
- QA teams aren't blocked waiting for infra
- Parallel development possible
- Faster iteration cycles

**Focus Shift**:
- Infrastructure team: Strategic planning, architecture design, optimization
- Development team: Building features, not waiting for resources
- Security team: Defining policies, not manual reviews
- Everyone: Focused on value-adding work

### Summary: Before vs After Terraform

| Aspect | Manual Provisioning | With Terraform |
|--------|-------------------|----------------|
| **Time per environment** | 2 hours | 5-10 minutes |
| **Consistency** | Varies by person | Identical every time |
| **Errors** | Frequent | Rare |
| **Cost** | High (people + resources) | Low (automation + optimization) |
| **Audit Trail** | None | Full Git history |
| **Scalability** | Doesn't scale | Scales infinitely |
| **Security** | Error-prone | Enforced by code |
| **Team Efficiency** | Bottlenecked | Empowered |

> 🎯 **Bottom Line**: Terraform transforms infrastructure management from a manual, error-prone bottleneck into an automated, reliable, scalable process. This is essential for modern cloud operations and DevOps practices.

---

## How Terraform Works

### High-Level Architecture

Understanding how Terraform interacts with cloud providers is crucial for effective usage.

[SCREENSHOT: Architecture diagram showing DevOps Engineer → Terraform Files → GitHub → Terraform CLI → AWS APIs → AWS Resources]

### Components Overview

#### 1. **DevOps Engineer / Cloud Team**
- **Role**: Write and maintain infrastructure code
- **Responsibility**: Define desired infrastructure state in .tf files
- **Skills**: Understanding of cloud resources, Terraform syntax, infrastructure patterns

#### 2. **Terraform Configuration Files (.tf)**
- **Extension**: `.tf`
- **Language**: HCL (HashiCorp Configuration Language)
- **Purpose**: Declare infrastructure resources and their configurations

#### 3. **Version Control System (GitHub/GitLab)**
- **Purpose**: Store and version Terraform configurations
- **Benefits**: 
  - Change tracking
  - Collaboration
  - Code review
  - Rollback capability

#### 4. **Terraform CLI**
- **Purpose**: Execute Terraform operations
- **Key Commands**: init, validate, plan, apply, destroy
- **Installation**: Command-line tool installed on local machine or CI/CD runners

#### 5. **Cloud Provider APIs (AWS/Azure/GCP)**
- **Purpose**: Actual resource creation, modification, deletion
- **How**: Terraform translates .tf files into API calls
- **Authentication**: Uses credentials (access keys, service principals, etc.)

#### 6. **Terraform Provider**
- **Purpose**: Plugins that enable Terraform to interact with cloud platforms
- **Examples**: AWS Provider, Azure Provider, GCP Provider
- **Note**: More details in next video (Day 2)

### HCL Language (HashiCorp Configuration Language)

#### What is HCL?

- **Created by**: HashiCorp specifically for Terraform
- **Purpose**: Human-readable and machine-readable configuration syntax
- **Similarity**: Similar to JSON but more intuitive and flexible
- **Complexity**: Not a full programming language—much simpler

#### Key Characteristics

✅ **Human Readable**: Easy to understand even without programming experience
✅ **Declarative**: Describe what you want, not how to create it
✅ **Simple Syntax**: Similar to JSON/YAML
✅ **Type Safe**: Built-in validation
✅ **Extensible**: Supports modules, variables, outputs

#### Simple HCL Example

```hcl
# This is a comment
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  
  tags = {
    Name = "WebServer"
    Environment = "Dev"
  }
}
```

> 💡 **Don't Worry**: HCL is NOT a complex programming language. If you can read JSON, you can learn HCL quickly. It's designed to be simple and intuitive.

### Terraform Workflow: Step-by-Step

#### Step 1: Write Terraform Configuration

**Action**: DevOps engineer creates .tf files

```hcl
# main.tf
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "main-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  
  tags = {
    Name = "public-subnet"
  }
}
```

[SCREENSHOT: VS Code showing example Terraform configuration file]

#### Step 2: Commit to Version Control

**Action**: Push code to GitHub/GitLab

```bash
git add .
git commit -m "Add VPC and subnet configuration"
git push origin main
```

**Benefits**:
- Change tracking
- Team collaboration
- Code review process
- Audit trail

[SCREENSHOT: GitHub repository showing Terraform files]

#### Step 3: Initialize Terraform

**Command**: `terraform init`

**Purpose**:
- Downloads required provider plugins (AWS, Azure, etc.)
- Initializes backend for state storage
- Prepares working directory

**When to Run**: 
- First time in a new project
- After adding new providers
- After changing backend configuration

**Example Output**:
```bash
$ terraform init

Initializing the backend...

Initializing provider plugins...
- Finding latest version of hashicorp/aws...
- Installing hashicorp/aws v5.23.0...
- Installed hashicorp/aws v5.23.0

Terraform has been successfully initialized!
```

[SCREENSHOT: Terminal showing terraform init output]

#### Step 4: Validate Configuration

**Command**: `terraform validate`

**Purpose**:
- Check syntax errors
- Validate configuration logic
- Ensure required arguments are present
- Catch issues before applying

**Example Output**:
```bash
$ terraform validate
Success! The configuration is valid.
```

**Example Error**:
```bash
$ terraform validate
Error: Missing required argument

  on main.tf line 5, in resource "aws_instance" "web":
   5: resource "aws_instance" "web" {

The argument "ami" is required, but no definition was found.
```

[SCREENSHOT: Terminal showing validation success and error examples]

#### Step 5: Plan Changes

**Command**: `terraform plan`

**Purpose**: 
- **DRY RUN** of what Terraform will do
- Shows resources to be created, modified, or deleted
- Preview before actual changes
- Safety mechanism to catch unintended changes

**Example Output**:
```bash
$ terraform plan

Terraform will perform the following actions:

  # aws_vpc.main will be created
  + resource "aws_vpc" "main" {
      + arn                    = (known after apply)
      + cidr_block             = "10.0.0.0/16"
      + id                     = (known after apply)
      + tags                   = {
          + "Name" = "main-vpc"
        }
    }

  # aws_subnet.public will be created
  + resource "aws_subnet" "public" {
      + cidr_block             = "10.0.1.0/24"
      + id                     = (known after apply)
      + vpc_id                 = (known after apply)
    }

Plan: 2 to add, 0 to change, 0 to destroy.
```

**Key Information Shown**:
- `+` Resources to be created (green)
- `-` Resources to be destroyed (red)
- `~` Resources to be modified (yellow)
- `<=` Resources to be read
- Total count of changes

> ⚠️ **Best Practice**: ALWAYS run `terraform plan` before `terraform apply` to review changes.

[SCREENSHOT: Terminal showing detailed terraform plan output with color coding]

#### Step 6: Apply Changes

**Command**: `terraform apply`

**Purpose**:
- Actually create/modify/delete resources
- Executes the plan
- Updates infrastructure to match configuration

**Process**:
1. Shows plan again (same as terraform plan)
2. Asks for confirmation: "Do you want to perform these actions?"
3. Type "yes" to proceed
4. Executes API calls to cloud provider
5. Updates state file

**Example Execution**:
```bash
$ terraform apply

Terraform will perform the following actions:
  [plan output shown]

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

aws_vpc.main: Creating...
aws_vpc.main: Creation complete after 3s [id=vpc-0123456789abcdef]
aws_subnet.public: Creating...
aws_subnet.public: Creation complete after 2s [id=subnet-0987654321fedcba]

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.
```

**Behind the Scenes**:
Terraform makes API calls to AWS:
```
POST https://ec2.amazonaws.com/
Action=CreateVpc
CidrBlock=10.0.0.0/16
```

[SCREENSHOT: Terminal showing terraform apply in progress with resource creation]

#### Step 7: Destroy Resources (When Needed)

**Command**: `terraform destroy`

**Purpose**:
- Delete all resources defined in Terraform configuration
- Clean up environments
- Cost savings for non-prod environments

**Use Cases**:
- End-of-day cleanup for dev/test environments
- Decommissioning projects
- Cost optimization

**Example Execution**:
```bash
$ terraform destroy

Terraform will perform the following actions:

  # aws_subnet.public will be destroyed
  - resource "aws_subnet" "public" {
      - id         = "subnet-0987654321fedcba" -> null
      - vpc_id     = "vpc-0123456789abcdef" -> null
    }

  # aws_vpc.main will be destroyed
  - resource "aws_vpc" "main" {
      - id         = "vpc-0123456789abcdef" -> null
      - cidr_block = "10.0.0.0/16" -> null
    }

Plan: 0 to add, 0 to change, 2 to destroy.

Do you really want to destroy all resources?
  Enter a value: yes

aws_subnet.public: Destroying... [id=subnet-0987654321fedcba]
aws_subnet.public: Destruction complete after 1s
aws_vpc.main: Destroying... [id=vpc-0123456789abcdef]
aws_vpc.main: Destruction complete after 2s

Destroy complete! Resources: 2 destroyed.
```

> ⚠️ **Warning**: Be very careful with `terraform destroy`. It will delete ALL resources managed by the configuration. Always double-check you're in the correct directory and environment.

[SCREENSHOT: Terminal showing terraform destroy confirmation and execution]

### Automation: CI/CD Integration

Instead of running commands manually, Terraform can be integrated into CI/CD pipelines.

#### GitHub Actions Example

**Workflow**:
1. Developer pushes code to GitHub
2. GitHub Actions automatically triggered
3. Terraform commands executed automatically
4. Infrastructure updated automatically

**Example GitHub Actions Workflow**:
```yaml
# .github/workflows/terraform.yml
name: Terraform Apply

on:
  push:
    branches: [ main ]

jobs:
  terraform:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v2
      
      - name: Terraform Init
        run: terraform init
      
      - name: Terraform Validate
        run: terraform validate
      
      - name: Terraform Plan
        run: terraform plan
      
      - name: Terraform Apply
        run: terraform apply -auto-approve
```

**Benefits**:
- No manual intervention
- Consistent execution
- Automated testing
- Faster deployments

[SCREENSHOT: GitHub Actions workflow running Terraform commands]

### How Terraform Interacts with AWS APIs

#### API Communication Flow

1. **Terraform Reads Configuration**: Parses .tf files
2. **Authentication**: Uses AWS credentials (access keys)
3. **API Calls**: Terraform makes HTTP requests to AWS APIs
4. **Resource Creation**: AWS creates/modifies resources
5. **Response**: AWS returns resource details (IDs, ARNs)
6. **State Update**: Terraform updates state file with resource information

#### Example API Call (Behind the Scenes)

When you create an EC2 instance with Terraform:

**Terraform Configuration**:
```hcl
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
}
```

**Actual AWS API Call Made**:
```http
POST / HTTP/1.1
Host: ec2.amazonaws.com
Action=RunInstances
ImageId=ami-0c55b159cbfafe1f0
InstanceType=t2.micro
MinCount=1
MaxCount=1
```

**AWS Response**:
```json
{
  "instanceId": "i-0123456789abcdef",
  "instanceState": "pending",
  "privateIpAddress": "10.0.1.5"
}
```

**Terraform Updates State**:
```json
{
  "resources": [
    {
      "type": "aws_instance",
      "name": "web",
      "instances": [
        {
          "attributes": {
            "id": "i-0123456789abcdef",
            "private_ip": "10.0.1.5"
          }
        }
      ]
    }
  ]
}
```

#### Terraform Provider's Role

- **AWS Provider**: Knows how to translate Terraform resources to AWS API calls
- **Authentication**: Handles AWS credential management
- **Resource Mapping**: Maps Terraform resource types to AWS services
- **State Management**: Tracks created resources

> 📝 **Note**: You don't need to understand API calls in detail. Terraform handles all of this for you. Just focus on writing correct .tf files.

### Workflow Summary

```
┌─────────────────────────────────────────────────────────┐
│  1. DevOps Engineer Writes .tf Files                    │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  2. Commit to GitHub                                     │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  3. Run: terraform init                                  │
│     (Download providers, initialize)                     │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  4. Run: terraform validate                              │
│     (Check for errors)                                   │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  5. Run: terraform plan                                  │
│     (Preview changes - DRY RUN)                          │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  6. Run: terraform apply                                 │
│     (Create/modify resources via AWS APIs)               │
└─────────────────┬───────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  7. AWS Resources Created/Modified                       │
└─────────────────────────────────────────────────────────┘
                  │
                  ▼
┌─────────────────────────────────────────────────────────┐
│  8. (Optional) Run: terraform destroy                    │
│     (Delete all resources)                               │
└─────────────────────────────────────────────────────────┘
```

---

## Terraform Installation and Setup

Now let's get Terraform installed and configured on your local machine.

### Step 1: Install Terraform

#### Official Installation Documentation

**Resource**: HashiCorp Official Installation Guide  
**URL**: https://developer.hashicorp.com/terraform/downloads

The official documentation provides installation instructions for all operating systems. You'll find detailed steps for:
- macOS
- Windows
- Linux (various distributions)

[SCREENSHOT: HashiCorp Terraform download page showing different OS options]

#### macOS Installation (Using Homebrew)

Homebrew is the recommended package manager for macOS.

**Prerequisites**: Ensure Homebrew is installed
```bash
# Check if Homebrew is installed
brew --version

# If not installed, install Homebrew first
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

**Installation Commands**:
```bash
# Add HashiCorp tap to Homebrew
brew tap hashicorp/tap

# Install Terraform
brew install hashicorp/tap/terraform
```

**What These Commands Do**:
- `brew tap hashicorp/tap`: Adds HashiCorp's official Homebrew repository
- `brew install hashicorp/tap/terraform`: Installs the latest stable version of Terraform

**Expected Output**:
```bash
==> Tapping hashicorp/tap
Cloning into '/usr/local/Homebrew/Library/Taps/hashicorp/homebrew-tap'...
remote: Enumerating objects: 1234, done.
Tapped 10 formulae (50 files, 1.2MB).

==> Installing terraform from hashicorp/tap
==> Downloading https://releases.hashicorp.com/terraform/1.13.3/terraform_1.13.3_darwin_amd64.zip
######################################################################## 100.0%
==> Installing terraform
🍺  /usr/local/Cellar/terraform/1.13.3: 6 files, 85.5MB, built in 12 seconds
```

[SCREENSHOT: Terminal showing successful Terraform installation via Homebrew]

#### Linux Installation

##### Ubuntu/Debian

```bash
# Add HashiCorp GPG key
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

# Add HashiCorp repository
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list

# Update and install
sudo apt update
sudo apt install terraform
```

##### CentOS/RHEL/Fedora

```bash
# Add HashiCorp repository
sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo

# Install Terraform
sudo yum install terraform
```

##### Amazon Linux 2

```bash
# Install yum-utils
sudo yum install -y yum-utils

# Add HashiCorp repository
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo

# Install Terraform
sudo yum install terraform
```

[SCREENSHOT: Terminal showing Linux installation process]

#### Windows Installation

**Option 1: Chocolatey Package Manager**
```powershell
# Install using Chocolatey
choco install terraform
```

**Option 2: Manual Installation**
1. Download Windows binary from https://developer.hashicorp.com/terraform/downloads
2. Extract ZIP file
3. Add terraform.exe to your PATH
4. Verify installation in Command Prompt or PowerShell

[SCREENSHOT: Windows installation showing download page and PATH configuration]

### Step 2: Verify Installation

After installation, verify Terraform is correctly installed and accessible.

**Command**:
```bash
terraform version
```

**Expected Output**:
```bash
Terraform v1.13.3
on darwin_amd64
```

**What This Shows**:
- **Terraform v1.13.3**: Installed version (yours may be different/newer)
- **darwin_amd64**: Operating system and architecture (macOS in this example)

**If Command Not Found**:
```bash
-bash: terraform: command not found
```

**Troubleshooting**:
- Ensure Terraform is in your PATH
- Restart terminal after installation
- Check installation completed without errors

[SCREENSHOT: Terminal showing terraform version output]

### Step 3: Set Up Command Alias

Create a shorter alias for the `terraform` command to speed up your workflow.

#### Bash/Zsh (macOS/Linux)

**Command**:
```bash
# Set alias for current session
alias tf='terraform'

# Make alias permanent (add to shell profile)
echo "alias tf='terraform'" >> ~/.bashrc    # For Bash
echo "alias tf='terraform'" >> ~/.zshrc     # For Zsh

# Reload shell configuration
source ~/.bashrc    # For Bash
source ~/.zshrc     # For Zsh
```

**Test Alias**:
```bash
# Now you can use 'tf' instead of 'terraform'
tf version

# Both commands work identically:
terraform version  # Full command
tf version         # Alias (shorter)
```

#### PowerShell (Windows)

**Command**:
```powershell
# Add to PowerShell profile
Set-Alias -Name tf -Value terraform

# Make permanent (add to profile)
Add-Content $PROFILE "Set-Alias -Name tf -Value terraform"
```

**Benefits of Alias**:
- ✅ Faster typing: `tf apply` vs `terraform apply`
- ✅ Less typos
- ✅ Industry standard (many engineers use this alias)

[SCREENSHOT: Terminal showing alias setup and testing]

### Step 4: Enable Bash Completion (Optional)

Terraform supports command autocompletion to help you type commands faster.

**What It Does**:
- Press TAB to autocomplete Terraform commands
- Suggests available subcommands
- Shows available options and flags

**Installation Command**:
```bash
terraform -install-autocomplete
```

**Expected Output**:
```bash
# If successfully installed
Autocomplete installed at: /Users/username/.bashrc

# If already installed
already installed in /Users/username/.bash_profile
```

**How to Use**:
```bash
# Type partial command and press TAB
tf app<TAB>      # Completes to: terraform apply
tf val<TAB>      # Completes to: terraform validate

# See available subcommands
tf <TAB><TAB>
# Shows: apply, console, destroy, fmt, init, plan, validate, etc.
```

> 💡 **Note**: After installing autocomplete, restart your terminal or run `source ~/.bashrc` for changes to take effect.

[SCREENSHOT: Terminal demonstrating autocomplete functionality]

### Step 5: Install VS Code Extension

Visual Studio Code has excellent Terraform support through official extensions.

#### Installation Steps

1. **Open VS Code**
2. **Open Extensions Panel**:
   - Click Extensions icon in sidebar (or press `Cmd+Shift+X` on Mac / `Ctrl+Shift+X` on Windows)
3. **Search for Terraform**:
   - Type "Terraform" in search box
4. **Install Official Extension**:
   - Look for "HashiCorp Terraform" (published by HashiCorp)
   - Click "Install" button

[SCREENSHOT: VS Code Extensions panel showing HashiCorp Terraform extension]

#### Extension Features

**Syntax Highlighting**:
- Color-coded Terraform syntax
- Easy to read .tf files

**IntelliSense**:
- Autocomplete for Terraform resources
- Suggestions for arguments and values
- Inline documentation

**Syntax Validation**:
- Real-time error detection
- Highlights syntax errors as you type

**Formatting**:
- Auto-format Terraform code
- Command: `Terraform: Format Document`

**Go to Definition**:
- Jump to module definitions
- Navigate to variable declarations

[SCREENSHOT: VS Code showing Terraform file with syntax highlighting and IntelliSense]

#### Recommended Settings

Add these settings to VS Code for better Terraform experience:

**File** → **Preferences** → **Settings** (or `Cmd+,` / `Ctrl+,`)

```json
{
  // Auto-format on save
  "[terraform]": {
    "editor.formatOnSave": true,
    "editor.defaultFormatter": "hashicorp.terraform"
  },
  
  // Enable Terraform language server
  "terraform.languageServer.enable": true,
  
  // Validate on save
  "terraform.validation.enable": true
}
```

[SCREENSHOT: VS Code settings panel with Terraform configurations]

### Step 6: Create Workspace Directory

Set up a dedicated directory for your Terraform projects.

**Commands**:
```bash
# Navigate to your projects directory
cd ~

# Create Terraform learning directory
mkdir terraform-learning
cd terraform-learning

# Create directory for Day 1
mkdir day-01-introduction
cd day-01-introduction

# Open in VS Code
code .
```

**Directory Structure**:
```
terraform-learning/
├── day-01-introduction/
├── day-02-providers/
├── day-03-resources/
└── ...
```

[SCREENSHOT: Terminal showing directory creation and VS Code opening the workspace]

### Step 7: Test Terraform Commands

Verify everything is working by running basic Terraform commands.

#### Test terraform init

**Command**:
```bash
terraform init
```

**Expected Output** (in empty directory):
```bash
Terraform initialized in an empty directory!

The directory has no Terraform configuration files. You may begin working
with Terraform immediately by creating Terraform configuration files.
```

**What This Means**:
- ✅ Terraform is correctly installed
- ✅ Command is working
- ⚠️ No configuration files yet (expected for now)

[SCREENSHOT: Terminal showing terraform init in empty directory]

#### Test Alias

**Command**:
```bash
tf init
```

**Expected Output**: Same as `terraform init`

**What This Confirms**:
- ✅ Alias is configured correctly
- ✅ Can use shorter `tf` command

#### Other Commands to Try

```bash
# Show Terraform help
tf --help
terraform --help

# Show version again
tf version

# Show available commands
tf
```

[SCREENSHOT: Terminal showing various Terraform help outputs]

### Installation Verification Checklist

Before proceeding, verify you have completed all steps:

- [ ] Terraform installed successfully
- [ ] `terraform version` shows version number
- [ ] Alias `tf` works correctly
- [ ] Bash completion installed (optional)
- [ ] VS Code extension installed
- [ ] Workspace directory created
- [ ] Can run `terraform init` without errors

> ✅ **Success**: If all items are checked, you're ready to start writing Terraform code!

### Troubleshooting Common Issues

#### Issue 1: "terraform: command not found"

**Cause**: Terraform not in PATH or installation incomplete

**Solutions**:
```bash
# Option 1: Restart terminal
exit
# Open new terminal

# Option 2: Check installation
which terraform

# Option 3: Verify PATH
echo $PATH

# Option 4: Reinstall Terraform
brew reinstall hashicorp/tap/terraform  # macOS
```

#### Issue 2: "Permission denied"

**Cause**: Insufficient permissions

**Solution**:
```bash
# Make terraform executable (Linux/Mac)
chmod +x /path/to/terraform

# Or reinstall with proper permissions
```

#### Issue 3: VS Code Extension Not Working

**Solutions**:
1. Reload VS Code window: `Cmd+Shift+P` → "Reload Window"
2. Reinstall extension
3. Check extension is enabled
4. Restart VS Code

#### Issue 4: Autocomplete Not Working

**Solution**:
```bash
# Reinstall autocomplete
terraform -install-autocomplete

# Reload shell
source ~/.bashrc  # or ~/.zshrc

# Restart terminal if still not working
```

---

## Course Resources

### Official Repository

**GitHub Repository**: [Link provided in Day 0 video]

The repository contains:
- Daily lesson materials
- Code examples and templates
- Practice tasks and challenges
- Solutions and explanations
- Additional resources and documentation

[SCREENSHOT: GitHub repository main page showing folder structure]

### Repository Structure

```
terraform-30-days/
├── day-00-introduction/
│   ├── README.md
│   └── submission-guidelines.md
├── day-01-iac-basics/
│   ├── README.md
│   ├── tasks.md
│   └── examples/
├── day-02-providers/
├── ...
└── resources/
    ├── cheatsheets/
    └── references/
```

### How to Access

1. **Visit Repository**: Go to GitHub link (shared in Day 0 video description)
2. **Star the Repository**: To bookmark and support the project
3. **Clone Locally** (Optional):
   ```bash
   git clone <repository-url>
   cd terraform-30-days
   ```
4. **Check Daily**: New content added daily for 30 days

[SCREENSHOT: GitHub repository showing day-by-day folders]

### Community Support

#### Discord Community

**Purpose**: Get help, ask questions, share progress

**Join Link**: [Provided in video description]

**Channels**:
- `#general`: General discussions
- `#help`: Technical support
- `#resources`: Shared learning materials
- `#wins`: Celebrate your achievements
- `#daily-tasks`: Task discussions

**Community Guidelines**:
- Be respectful and helpful
- Search before asking (your question might be answered)
- Share your learning and help others
- Post error messages/screenshots for better help

[SCREENSHOT: Discord server showing different channels]

#### Social Media

Follow for updates, tips, and additional content:
- **YouTube**: [Channel link in description]
- **Twitter**: [Handle in description]
- **LinkedIn**: [Profile in description]

**What You'll Get**:
- Daily reminders
- Quick tips and tricks
- Community highlights
- Bonus content

### Prerequisites Checklist

Before starting hands-on Terraform:

#### AWS Knowledge (Required)
- [ ] Understand basic AWS services (EC2, VPC, S3, RDS)
- [ ] Know how to navigate AWS Console
- [ ] Created AWS account with appropriate permissions
- [ ] Understand AWS pricing basics (to avoid unexpected charges)

#### Development Tools (Required)
- [ ] Visual Studio Code installed and configured
- [ ] Git installed
- [ ] Basic Git commands (clone, commit, push, pull)
- [ ] Terminal/Command line familiarity

#### Programming Concepts (Helpful)
- [ ] Basic Linux command line usage
- [ ] Shell scripting fundamentals
- [ ] Understanding of YAML syntax
- [ ] Understanding of JSON format
- [ ] Basic programming logic (variables, loops, conditionals)

> ⚠️ **Important**: You don't need advanced knowledge in any of these areas. Basic familiarity is sufficient. The course will teach Terraform-specific concepts.

### 30 Days Challenge

#### Challenge Overview

**Duration**: 30 days
**Format**: Daily videos with hands-on tasks
**Goal**: Master Terraform for AWS infrastructure

**What You'll Learn**:
- Terraform fundamentals
- AWS resource provisioning
- Best practices and patterns
- Real-world project implementation
- Advanced Terraform features

#### Prizes and Recognition

**Participation Requirements**:
- Complete daily tasks
- Submit work to GitHub
- Engage with community

**Prizes**: [Details in Day 0 video]

**Recognition**:
- Certificates for completion
- Featured in community highlights
- Portfolio-ready projects

#### How to Participate

1. **Watch Daily Video**: Released daily for 30 days
2. **Complete Task**: Practice exercises in GitHub repo
3. **Submit Work**:
   - Create your own GitHub repository
   - Complete the day's task
   - Submit link as per submission guidelines
4. **Engage**: Ask questions in Discord, help others

#### Submission Guidelines

**Location**: `day-00-introduction/submission-guidelines.md` in repo

**Typical Process**:
1. Fork the repository
2. Create your solution in your forked repo
3. Submit pull request or form submission
4. Deadline: Usually within 24-48 hours

> 📝 **Note**: Check Day 0 video and repository for exact submission process and deadlines.

[SCREENSHOT: Submission guidelines document]

### Request to Viewers

> 🎥 **Important Message from Instructor**:
> 
> "70% of viewers watch these videos without subscribing. If you're finding this content valuable, please subscribe to the channel. It helps us create more high-quality content at a faster pace without compromising on quality. Your subscription makes a huge difference!"

**How to Support**:
- ✅ Subscribe to the YouTube channel
- 👍 Like the videos
- 💬 Comment with questions or feedback
- 🔔 Enable notifications for new videos
- 📤 Share with others who might benefit

---

## Next Steps

### What's Coming in Day 2

**Topic**: Terraform Providers, Version Control, Version Constraints, and Operators

**Key Concepts You'll Learn**:
- What are Terraform providers?
- How providers enable multi-cloud support
- Provider configuration and authentication
- Version constraints for providers
- Terraform operators and their usage
- Best practices for provider management

**Preparation**:
- Review today's material
- Complete Day 1 task (in GitHub repository)
- Have AWS credentials ready (for hands-on)

### Day 1 Task

**Location**: `terraform-30-days/day-01-iac-basics/tasks.md`

**Typical Day 1 Tasks** (check repo for actual requirements):
1. Install Terraform and verify installation
2. Set up VS Code with Terraform extension
3. Create your first .tf file (even if empty)
4. Run `terraform init` successfully
5. Document your setup process
6. Join Discord community
7. Submit completion evidence

**Submission Deadline**: [Check repository]

### Prepare for Hands-On

Starting from Day 2, ALL videos will be hands-on. Prepare by:

1. **AWS Account Setup**:
   ```bash
   # Configure AWS CLI with your credentials
   aws configure
   ```
   
2. **Workspace Ready**:
   ```bash
   # Ensure your workspace is organized
   cd ~/terraform-learning
   mkdir day-02-providers
   ```

3. **Review Completed**:
   - Re-watch sections you didn't understand
   - Note down questions for Discord community
   - Complete all Day 1 tasks

### Learning Tips

**For Best Results**:
- ✅ **Watch in Order**: Don't skip ahead; concepts build on each other
- ✅ **Type Along**: Don't just watch—type the code yourself
- ✅ **Experiment**: Try variations of what's taught
- ✅ **Ask Questions**: Use Discord when stuck
- ✅ **Complete Tasks**: Practice solidifies learning
- ✅ **Stay Consistent**: Daily learning is more effective than binge-watching

**Time Commitment**:
- Video watching: 15-30 minutes/day
- Hands-on practice: 30-60 minutes/day
- Total: ~1-1.5 hours/day for 30 days

> 💡 **Pro Tip**: Set a specific time each day for Terraform learning to build a consistent habit.

### Additional Resources

**Official Terraform Documentation**:
- Website: https://developer.hashicorp.com/terraform/docs
- Tutorials: https://developer.hashicorp.com/terraform/tutorials
- Registry: https://registry.terraform.io/

**Recommended Reading**:
- Terraform: Up & Running (book by Yevgeniy Brikman)
- HashiCorp's official tutorials
- AWS documentation for services you'll provision

**Practice Environments**:
- AWS Free Tier: https://aws.amazon.com/free/
- Terraform Cloud (free tier): https://app.terraform.io/

---

## Summary

### Key Takeaways

1. **Infrastructure as Code (IaC)**:
   - Write code to provision infrastructure
   - Replace manual console clicking
   - Version controlled and repeatable

2. **Why Terraform**:
   - Universal tool (works with multiple cloud providers)
   - Most popular IaC tool in industry
   - Simple HCL language (not complex programming)
   - Active community and extensive documentation

3. **Problems with Manual Provisioning**:
   - Time-consuming (hours per environment)
   - Error-prone (human mistakes)
   - Inconsistent (environment drift)
   - Expensive (personnel and cloud costs)
   - No audit trail
   - Doesn't scale

4. **Terraform Benefits**:
   - Massive time savings (hours → minutes)
   - Consistent environments
   - Version controlled changes
   - Reduced errors
   - Cost optimization
   - Team empowerment
   - Scalable to hundreds of applications

5. **How Terraform Works**:
   - Write .tf files in HCL language
   - Store in version control (Git)
   - Run terraform commands (init, plan, apply)
   - Terraform calls cloud provider APIs
   - Resources created/modified/deleted
   - Changes tracked in state file

6. **Installation Complete**:
   - Terraform installed and verified
   - VS Code configured with extensions
   - Aliases set up for efficiency
   - Ready for hands-on learning

### What You Accomplished Today

✅ Understood the need for Infrastructure as Code  
✅ Learned why Terraform is the industry standard  
✅ Grasped the challenges of manual infrastructure provisioning  
✅ Understood how Terraform solves these problems  
✅ Learned the high-level Terraform workflow  
✅ Installed and configured Terraform  
✅ Set up development environment  
✅ Ready to write Terraform code

### Motivation for the Journey

> 💪 **You're Starting Something Valuable**:
> 
> Terraform is one of the most in-demand DevOps skills. By completing this 30-day challenge, you'll:
> - Master a critical cloud infrastructure tool
> - Add impressive projects to your portfolio
> - Gain confidence in cloud automation
> - Be job-ready for DevOps/Cloud roles
> - Join a community of learners
>
> **Stick with it!** The best learning happens when you're consistent. See you tomorrow for Day 2!

---

## Quick Reference: Commands Learned

### Terraform Commands

```bash
# Check Terraform version
terraform version

# Initialize Terraform (download providers)
terraform init

# Validate configuration syntax
terraform validate

# Preview changes (dry run)
terraform plan

# Apply changes (create infrastructure)
terraform apply

# Destroy all resources
terraform destroy

# Show help
terraform --help

# Install autocomplete
terraform -install-autocomplete
```

### Using Alias

```bash
# All terraform commands work with 'tf' alias
tf version
tf init
tf validate
tf plan
tf apply
tf destroy
```

### Workspace Setup Commands

```bash
# Create and navigate to project directory
mkdir -p ~/terraform-learning/day-01-introduction
cd ~/terraform-learning/day-01-introduction

# Open in VS Code
code .

# Set Terraform alias (Bash/Zsh)
echo "alias tf='terraform'" >> ~/.bashrc
source ~/.bashrc
```

---

## Notes and Reminders

### Important Reminders

- 🎯 **Complete Daily Tasks**: Don't just watch—practice!
- 💬 **Join Discord**: Get help when stuck
- 📚 **Check GitHub Repo**: All resources and tasks available
- ⭐ **Star the Repo**: Bookmark and support the project
- 🔔 **Subscribe to Channel**: Support content creation

### Day 1 Task Location

Repository: `terraform-30-days/day-01-iac-basics/tasks.md`

### Next Video Preview

**Day 2 Topic**: Terraform Providers, Version Control, and Constraints

**What to Expect**:
- Deep dive into Terraform providers
- How to configure AWS provider
- Version constraints and why they matter
- Hands-on: Write your first Terraform configuration

### Common Questions

**Q: Do I need to be a programmer to learn Terraform?**  
A: No! HCL is a configuration language, not a programming language. If you can read JSON/YAML, you can learn HCL.

**Q: How much will AWS cost during this course?**  
A: Most exercises use Free Tier resources. Be mindful to destroy resources when done. Estimated cost: $0-10 for entire course if managed properly.

**Q: Can I use Azure or GCP instead of AWS?**  
A: The course focuses on AWS, but concepts apply to all clouds. For learning, stick with AWS examples, then apply knowledge to other clouds.

**Q: What if I miss a day?**  
A: You can catch up! Videos remain available. Complete tasks at your own pace, though daily consistency is recommended.

**Q: Do I need Terraform Cloud or Enterprise?**  
A: No, Terraform CLI (free, open-source) is sufficient for this entire course.

---

## Glossary

**Infrastructure as Code (IaC)**: Managing infrastructure through code rather than manual processes

**Terraform**: Universal IaC tool by HashiCorp for provisioning cloud infrastructure

**HCL**: HashiCorp Configuration Language, the syntax used in .tf files

**Provider**: Plugin that enables Terraform to interact with specific cloud platforms (AWS, Azure, GCP)

**.tf File**: Terraform configuration file with .tf extension

**terraform init**: Command to initialize Terraform and download providers

**terraform plan**: Command to preview infrastructure changes (dry run)

**terraform apply**: Command to create/modify infrastructure

**terraform destroy**: Command to delete all infrastructure

**State File**: Terraform's record of managed infrastructure

**DRY**: Don't Repeat Yourself principle

**API**: Application Programming Interface (how Terraform talks to cloud providers)

**Version Control**: System for tracking code changes (e.g., Git)

**CI/CD**: Continuous Integration/Continuous Deployment automation

---

**End of Day 1 Documentation**

*Ready to continue? Complete the Day 1 task and move to Day 2!*

---

## Document Metadata

**Created**: Day 1 of 30 Days Terraform Challenge  
**Topic**: Introduction to Terraform and Infrastructure as Code  
**Duration**: ~20 minutes video + 30-60 minutes hands-on  
**Prerequisites**: AWS fundamentals, VS Code, Git  
**Next Topic**: Terraform Providers and Version Control  

**Course Repository**: [Link in video description]  
**Discord Community**: [Link in video description]  
**Instructor**: [Name from video]

---


# 🚀 Terraform 30 Days Learning Journey

<div align="center">

![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Azure](https://img.shields.io/badge/azure-%230072C6.svg?style=for-the-badge&logo=microsoftazure&logoColor=white)
![GCP](https://img.shields.io/badge/GoogleCloud-%234285F4.svg?style=for-the-badge&logo=google-cloud&logoColor=white)

**Master Infrastructure as Code with Terraform in 30 Days**

[Getting Started](#-getting-started) • [Course Structure](#-course-structure) • [Prerequisites](#-prerequisites) • [Contributing](#-contributing)

</div>

---

## 📚 About This Repository

Welcome to my **30 Days of Terraform** learning journey! This repository documents my comprehensive hands-on experience mastering Infrastructure as Code (IaC) using HashiCorp Terraform, focusing primarily on AWS cloud infrastructure.

### 🎯 Learning Objectives

- ✅ Master Terraform fundamentals and advanced concepts
- ✅ Provision and manage AWS infrastructure programmatically
- ✅ Implement Infrastructure as Code best practices
- ✅ Build production-ready, scalable cloud architectures
- ✅ Integrate Terraform with CI/CD pipelines
- ✅ Develop reusable Terraform modules
- ✅ Manage multi-environment deployments

---

## 🗂️ Repository Structure

```
terraform-30days-learning/
├── 📂 day-01-iac-introduction/
│   ├── README.md                    # Day 1 complete documentation
│   ├── notes.md                     # Key concepts and takeaways
│   └── screenshots/                 # Visual references
├── 📂 day-02-providers/
│   ├── README.md
│   ├── main.tf
│   └── examples/
├── 📂 day-03-resources/
├── 📂 day-04-variables/
├── ...
├── 📂 day-30-capstone-project/
├── 📂 resources/
│   ├── cheatsheets/
│   ├── best-practices/
│   └── troubleshooting/
├── 📂 projects/                     # Real-world implementation projects
└── README.md                        # This file
```

---

## 📅 Course Structure

### Week 1: Foundations (Days 1-7)
- **Day 1**: Introduction to Infrastructure as Code & Terraform
- **Day 2**: Terraform Providers & Version Control
- **Day 3**: Resources & Resource Blocks
- **Day 4**: Variables & Data Types
- **Day 5**: Outputs & Local Values
- **Day 6**: Terraform State Management
- **Day 7**: Week 1 Project - Multi-Tier Architecture

### Week 2: Intermediate Concepts (Days 8-14)
- **Day 8**: Terraform Modules - Introduction
- **Day 9**: Creating Custom Modules
- **Day 10**: Module Registry & Public Modules
- **Day 11**: Count & For Each
- **Day 12**: Conditional Expressions
- **Day 13**: Dynamic Blocks
- **Day 14**: Week 2 Project - Modular Infrastructure

### Week 3: Advanced Topics (Days 15-21)
- **Day 15**: Remote State & Backends
- **Day 16**: Terraform Workspaces
- **Day 17**: Terraform Cloud Integration
- **Day 18**: Provisioners & Local-Exec
- **Day 19**: Terraform Import
- **Day 20**: Terraform Functions
- **Day 21**: Week 3 Project - Enterprise Architecture

### Week 4: Production & Best Practices (Days 22-28)
- **Day 22**: Testing Terraform Code
- **Day 23**: CI/CD Pipeline Integration
- **Day 24**: Security Best Practices
- **Day 25**: Cost Optimization Strategies
- **Day 26**: Multi-Cloud Deployments
- **Day 27**: Disaster Recovery Planning
- **Day 28**: Monitoring & Observability

### Week 5: Capstone (Days 29-30)
- **Day 29**: Capstone Project Planning & Setup
- **Day 30**: Capstone Project Implementation & Review

---

## 🛠️ Prerequisites

### Required Knowledge
- Basic understanding of cloud computing concepts
- Familiarity with AWS services (EC2, VPC, S3, RDS)
- Command line proficiency (Bash/PowerShell)
- Basic Git and version control understanding
- JSON/YAML configuration file formats

### Required Tools

| Tool | Version | Purpose |
|------|---------|---------|
| Terraform | >= 1.13 | Infrastructure provisioning |
| AWS CLI | >= 2.x | AWS interaction |
| Git | >= 2.x | Version control |
| VS Code | Latest | Code editor |
| Docker | >= 20.x | Container testing (optional) |

### Setup Instructions

```bash
# Clone this repository
git clone https://github.com/uthrapathy-m/terraform-30days-learning.git
cd terraform-30days-learning

# Install Terraform (macOS)
brew tap hashicorp/tap
brew install hashicorp/tap/terraform

# Install Terraform (Linux)
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform

# Verify installation
terraform version

# Configure AWS CLI
aws configure
```

---

## 🚀 Getting Started

### Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/uthrapathy-m/terraform-30days-learning.git
   cd terraform-30days-learning
   ```

2. **Navigate to Day 1**
   ```bash
   cd day-01-iac-introduction
   ```

3. **Read the documentation**
   ```bash
   cat README.md
   # or open in your preferred markdown viewer
   ```

4. **Start learning and coding!**

### Daily Learning Workflow

1. 📺 Watch the daily video lesson
2. 📖 Review the day's documentation in this repository
3. 💻 Complete hands-on exercises
4. 📝 Document your learning and challenges
5. 🔄 Commit your work to this repository
6. 🎯 Complete the daily task/challenge

---

## 📖 Learning Resources

### Official Documentation
- [Terraform Official Docs](https://developer.hashicorp.com/terraform/docs)
- [Terraform Registry](https://registry.terraform.io/)
- [AWS Terraform Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

### Books & Guides
- 📚 Terraform: Up & Running by Yevgeniy Brikman
- 📚 Terraform Best Practices Guide
- 📚 AWS Well-Architected Framework

### Community Resources
- 💬 [Terraform Discussion Forum](https://discuss.hashicorp.com/c/terraform-core)
- 🌐 [r/Terraform Subreddit](https://reddit.com/r/Terraform)
- 📺 [HashiCorp YouTube Channel](https://www.youtube.com/c/HashiCorp)

---

## 💡 Key Concepts & Learnings

### Infrastructure as Code Benefits
- ✅ **Version Control**: Track all infrastructure changes in Git
- ✅ **Consistency**: Identical environments across dev, staging, prod
- ✅ **Automation**: Eliminate manual provisioning errors
- ✅ **Scalability**: Deploy hundreds of resources in minutes
- ✅ **Documentation**: Code serves as infrastructure documentation
- ✅ **Cost Optimization**: Destroy non-prod environments when not needed

### Terraform Core Principles
- **Declarative Configuration**: Describe desired state, not steps
- **Provider Architecture**: Multi-cloud support through providers
- **State Management**: Track real-world infrastructure
- **Plan Before Apply**: Preview changes before execution
- **Modularity**: Reusable, composable infrastructure components

---

## 🏗️ Projects

### Mini Projects (Weekly)
- 🏢 **Week 1**: Three-Tier Web Application Architecture
- 🔐 **Week 2**: Secure VPC with Bastion Host
- 🌐 **Week 3**: Multi-Region Disaster Recovery Setup
- 🚀 **Week 4**: CI/CD Pipeline with Terraform

### Capstone Project (Day 29-30)
- 🎯 **Full-Stack Application**: Complete production-grade infrastructure
- 🔧 **Technologies**: Terraform, AWS, Docker, CI/CD
- 📊 **Components**: VPC, ECS, RDS, CloudFront, Route53, Monitoring

---

## 🤝 Contributing

While this is a personal learning repository, I welcome:

- 🐛 Bug reports and fixes
- 💡 Suggestions for improvements
- 📚 Additional learning resources
- 🤔 Questions and discussions

Feel free to open an issue or submit a pull request!

---

## 📊 Progress Tracker

Track my daily progress through the 30-day challenge:

| Week | Days | Status | Completion |
|------|------|--------|------------|
| Week 1 | 1-7 | 🟢 In Progress | ██░░░░░░░░ 20% |
| Week 2 | 8-14 | ⚪ Not Started | ░░░░░░░░░░ 0% |
| Week 3 | 15-21 | ⚪ Not Started | ░░░░░░░░░░ 0% |
| Week 4 | 22-28 | ⚪ Not Started | ░░░░░░░░░░ 0% |
| Week 5 | 29-30 | ⚪ Not Started | ░░░░░░░░░░ 0% |

### Completed Days
- ✅ Day 1: Infrastructure as Code & Terraform Introduction

---

## 🎖️ Achievements & Milestones

- 🎯 **Day 1**: Environment setup complete, first Terraform commands executed
- 🚧 More achievements to unlock...

---

## 📝 Notes & Reflections

### Key Takeaways So Far

**Day 1 Insights:**
- Manual infrastructure provisioning doesn't scale for enterprise environments
- Terraform reduces provisioning time from hours to minutes
- IaC enables consistent, version-controlled infrastructure
- HCL syntax is approachable and not a full programming language

---

## 🔧 Troubleshooting

### Common Issues & Solutions

<details>
<summary>❌ "terraform: command not found"</summary>

**Solution:**
```bash
# Ensure Terraform is in PATH
which terraform

# Reinstall if needed
brew reinstall hashicorp/tap/terraform
```
</details>

<details>
<summary>❌ AWS credentials not configured</summary>

**Solution:**
```bash
# Configure AWS CLI
aws configure

# Or set environment variables
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```
</details>

<details>
<summary>❌ Terraform state locked</summary>

**Solution:**
```bash
# Force unlock (use with caution)
terraform force-unlock LOCK_ID

# Or wait for lock to expire
```
</details>

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **HashiCorp** - For creating Terraform and excellent documentation
- **AWS** - For comprehensive cloud services
- **Course Instructor** - For structured learning path and guidance
- **Community** - For support and shared knowledge

---

## 📞 Connect With Me

- 💼 **LinkedIn**: [[uthrapathy\]](https://www.linkedin.com/in/uthrapathy/)
- 🐱 **GitHub**: [@uthrapathy-m](https://github.com/uthrapathy-m)
- 📧 **Email**: mail.uthrapathy@gmail.com
- 🌐 **Blog/Portfolio**: [[Portfolio](https://uthrapathy.netlify.app/)]

---

<div align="center">

### ⭐ If you find this repository helpful, please consider giving it a star!

**Happy Learning! 🚀**

*Last Updated: December 30, 2025*

</div>

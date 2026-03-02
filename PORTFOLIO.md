# Flask Web Application Infrastructure with Terraform/OpenTofu

## Project Overview

Designed and implemented a fully automated Infrastructure as Code (IaC) solution for deploying a Flask web application on AWS EC2. This project demonstrates expertise in cloud infrastructure automation, modular architecture design, and modern DevOps practices using dual-compatible IaC tools (Terraform and OpenTofu) to provision and manage production-ready infrastructure.

## Technical Challenge

The project addresses the need for automated, repeatable, and consistent infrastructure deployment while maintaining flexibility between open-source (OpenTofu) and commercial (Terraform) IaC solutions. It eliminates manual configuration errors, provides a modular reusable architecture, and demonstrates complete infrastructure automation from networking through application deployment.

## Architecture & Design

### Modular Infrastructure Architecture

**Networking Module**
- Custom VPC with configurable CIDR blocks for network isolation
- Public subnet with Internet Gateway for external connectivity
- Route tables with appropriate associations for traffic management
- Multi-AZ support with configurable availability zone placement

**Security Module**
- Security groups with least-privilege access control (ports 22, 80)
- SSH key pair management with automated deployment
- Network-level traffic filtering and access control
- Secure remote access configuration

**Compute Module**
- Ubuntu 22.04 LTS EC2 instances (t2.micro for cost efficiency)
- Automated application provisioning using Terraform provisioners
- File provisioner for application code deployment
- Remote-exec provisioner for dependency installation and service startup
- Complete automated bootstrapping from bare instance to running application

## Technologies & Tools

**Infrastructure & Cloud**
- **Terraform & OpenTofu** - Dual-compatible IaC with automatic tool detection
- **AWS VPC** - Custom virtual networking with isolation
- **Amazon EC2** - Compute resources for application hosting
- **AWS Security Groups** - Network-level firewall rules
- **AWS Key Pairs** - SSH authentication management

**Application Stack**
- **Python 3.x** - Application runtime
- **Flask 3.0+** - Lightweight web framework
- **Ubuntu 22.04 LTS** - Stable Linux distribution
- **Gunicorn** - Production WSGI server

**DevOps & Automation**
- **Bash Scripting** - Automated deployment and validation workflows
- **Git** - Version control with proper .gitignore practices
- **SSH** - Secure remote access and provisioning

## Key Features & Accomplishments

### Dual IaC Tool Support
- Automatic detection of Terraform or OpenTofu installation
- Consistent functionality across both tools
- Demonstrates flexibility and vendor independence
- All scripts intelligently adapt to available tooling

### Modular Architecture
- Three separate reusable modules (networking, security, compute)
- Clean separation of concerns for maintainability
- Easy to extend and customize for different projects
- Module outputs and inputs designed for composability

### Full Automation
- One-command deployment via helper scripts
- Pre-deployment validation script checks all prerequisites
- Automated provisioning eliminates manual configuration steps
- Infrastructure destruction with safety confirmations

### Security Best Practices
- VPC network isolation from default networks
- Security groups with minimal required ports
- SSH key-based authentication (no password access)
- Sensitive files protected with .gitignore
- Private key path flexibility for different environments

### Production-Ready Structure
- Comprehensive documentation with examples
- Environment variable configuration via .tfvars files
- Clear project organization following best practices
- Helper scripts for common operations

## Technical Implementation

### Modular Terraform Codebase
Implemented reusable modules with clear interfaces:
- **Networking Module** - VPC, subnets, Internet Gateway, routing
- **Security Module** - Security groups, SSH key pairs
- **Compute Module** - EC2 instances with automated provisioning

Each module includes:
- `main.tf` - Resource definitions
- `variables.tf` - Input parameters
- `outputs.tf` - Module outputs for composition

### Configuration Management
- Variables-driven deployment for easy customization
- Example configuration template (terraform.tfvars.example)
- Regional AMI selection support
- Flexible networking and security configuration

### Automation Scripts
**deploy.sh** - Complete deployment automation
- Tool detection (Terraform/OpenTofu)
- Prerequisites validation
- Interactive plan review
- Automated apply and output display

**validate.sh** - Pre-deployment validation
- Checks tool installation
- Verifies AWS credentials
- Validates required variables
- Tests configuration syntax

**destroy.sh** - Safe infrastructure teardown
- Double confirmation prompts
- Preview of resources to destroy
- Clean removal of all infrastructure

### Provisioning Strategy
Implemented multi-stage provisioning:
1. **File Provisioner** - Copies Python application and templates
2. **Remote-exec Provisioner** - Installs dependencies and starts service
3. Automated service configuration for port 80
4. Background process management for persistent service

## Skills Demonstrated

- **Infrastructure as Code** - Advanced Terraform/OpenTofu module design
- **Cloud Architecture** - AWS VPC, EC2, and networking design
- **Modular Design** - Reusable, composable infrastructure components
- **Security** - AWS security groups, SSH key management, network isolation
- **Automation** - Bash scripting, provisioners, deployment automation
- **DevOps Practices** - Version control, documentation, operational scripts
- **Python Development** - Flask application development and deployment
- **Linux Administration** - Ubuntu system configuration, service management
- **Tool Flexibility** - Vendor-independent IaC implementation

## Project Impact

This infrastructure solution provides:
- **100% automation** - Zero manual steps from code to running application
- **Rapid deployment** - Complete infrastructure and application in 5-10 minutes
- **Consistency** - Identical deployments every time, no configuration drift
- **Cost efficiency** - Uses t2.micro instances (AWS Free Tier eligible)
- **Reusable components** - Modules can be used in other projects
- **Learning value** - Demonstrates professional IaC practices for portfolio/education

### Measurable Results
- Deployment time: ~5-10 minutes (fully automated)
- Infrastructure cost: ~$8.50/month (or free with AWS Free Tier)
- Code organization: 8 resource types across 3 modules
- Lines of code: ~800 (Terraform + Python + documentation)

## Future Enhancements

- Implement Application Load Balancer for high availability
- Add Auto Scaling Groups for dynamic capacity management
- Implement HTTPS with AWS Certificate Manager
- Add Amazon RDS for database backend
- Integrate CloudWatch monitoring and alerting
- Implement blue-green deployment strategy
- Add AWS Systems Manager Session Manager (replacing SSH)
- Create CI/CD pipeline with GitHub Actions
- Implement infrastructure testing with Terratest
- Add CloudFront CDN distribution
- Container-based deployment with ECS/EKS

---

**Repository:** [github.com/tomtucker/terraform-flask-deploy](https://github.com/tomtucker/terraform-flask-deploy)

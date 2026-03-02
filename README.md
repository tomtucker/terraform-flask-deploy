# Terraform Flask Deploy

A portfolio project demonstrating professional Infrastructure as Code (IaC) practices for deploying a Flask web application on AWS EC2 using Terraform or OpenTofu with modular architecture and automated provisioning.

## 📋 Project Description

This project demonstrates professional DevOps practices by automating the complete deployment of a Flask web application to AWS infrastructure. It showcases:

- **Dual compatibility** - Works with both Terraform and OpenTofu
- **Modular architecture** for reusability and maintainability
- **Automated provisioning** using file and remote-exec provisioners
- **Complete networking stack** (VPC, subnets, gateways, routing)
- **Security best practices** with security groups and SSH key management
- **Helper scripts** for streamlined deployment workflows
- **Production-ready structure** following industry standards

The Flask application displays a curated list of recommended books for Cloud and DevOps learning.

## 🏗️ Architecture

![Architecture Diagram](https://github.com/mathesh-me/application-deployment-in-aws-terraform/assets/144098846/03e4386d-3d6f-4d96-ba07-fe828175a634)

### Infrastructure Components

#### Networking Layer
- **VPC** - Isolated virtual network (default: 10.0.0.0/16)
- **Public Subnet** - Internet-facing subnet in specified AZ
- **Internet Gateway** - Enables internet connectivity
- **Route Table** - Routes traffic to internet gateway
- **Route Table Association** - Links subnet to route table

#### Security Layer
- **Security Group** - Controls inbound/outbound traffic
  - Port 80 (HTTP) - Web traffic
  - Port 22 (SSH) - Remote access
- **Key Pair** - SSH authentication for EC2 access

#### Compute Layer
- **EC2 Instance** - Ubuntu-based web server (t2.micro)
- **Provisioners** - Automated application deployment
  - File provisioner - Copies application files
  - Remote-exec provisioner - Installs dependencies and starts app

## 📁 Project Structure

```
terraform-flask-deploy/
├── README.md                          # Project documentation
├── .gitignore                         # Git ignore rules
│
├── app/                               # Flask Application
│   ├── app.py                        # Flask web server
│   ├── requirements.txt              # Python dependencies
│   └── templates/
│       └── index.html                # HTML template
│
├── terraform/                         # Infrastructure as Code
│   ├── main.tf                       # Main configuration & module orchestration
│   ├── variables.tf                  # Input variable definitions
│   ├── outputs.tf                    # Output definitions
│   ├── provider.tf                   # AWS provider configuration
│   ├── terraform.tfvars              # Variable values (gitignored)
│   ├── terraform.tfvars.example      # Example configuration template
│   │
│   ├── modules/                      # Reusable Terraform modules
│   │   ├── networking/              # VPC, subnet, IGW, route tables
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   │
│   │   ├── security/                # Security groups, key pairs
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   │
│   │   └── compute/                 # EC2 instance with provisioners
│   │       ├── main.tf
│   │       ├── variables.tf
│   │       └── outputs.tf
│
├── scripts/                           # Automation scripts
│   ├── deploy.sh                     # Automated deployment
│   ├── destroy.sh                    # Infrastructure teardown
│   └── validate.sh                   # Pre-deployment validation
│
└── docs/                              # Documentation
    ├── setup.md                      # Environment setup guide
    ├── providers.md                  # Provider configuration
    ├── resources.md                  # Resource details
    ├── variables.md                  # Variable configuration
    ├── flask-app.md                  # Application details
    ├── outputs.md                    # Output configuration
    └── deployment.md                 # Deployment instructions
```

## ✨ Key Features

### 🏗️ Modular Architecture
- **Separation of Concerns** - Networking, security, and compute in separate modules
- **Reusability** - Modules can be used across different projects
- **Maintainability** - Easy to update and debug individual components
- **Scalability** - Simple to extend with additional modules

### 🤖 Full Automation
- **One-Command Deployment** - Complete infrastructure with `./scripts/deploy.sh`
- **Validation Script** - Pre-flight checks before deployment
- **Automated Provisioning** - Application deployment without manual steps
- **Clean Teardown** - Safe infrastructure destruction

### 🔒 Security Best Practices
- **VPC Isolation** - Network segregation
- **Security Groups** - Minimal required ports
- **SSH Key Authentication** - No password-based access
- **Gitignore Protection** - Sensitive files never committed

### 📦 Production Ready
- **Version Control Friendly** - Proper .gitignore configuration
- **Documentation** - Comprehensive guides and examples
- **Error Handling** - Clear error messages and validation
- **Dependencies Tracked** - requirements.txt for Python packages

## 🚀 Quick Start

### Prerequisites

Before you begin, ensure you have:

- **AWS Account** with appropriate permissions
- **Terraform (v1.0+) OR OpenTofu (v1.6+)** - Choose one:
  - [Terraform Install Guide](https://www.terraform.io/downloads)
  - [OpenTofu Install Guide](https://opentofu.org/docs/intro/install)
- **AWS CLI** configured - Run `aws configure`
- **SSH Key Pair** for EC2 access
- **Text Editor** (VS Code recommended)

> **Note:** The project automatically detects and uses either Terraform or OpenTofu. You only need to install one.

### Step 1: Clone and Setup

```bash
git clone <your-repo-url>
cd terraform-flask-deploy
```

### Step 2: Generate SSH Keys (if needed)

```bash
# Generate a new SSH key pair
ssh-keygen -t rsa -b 4096 -f ~/.ssh/terraform_flask_key

# View your public key
cat ~/.ssh/terraform_flask_key.pub
```

### Step 3: Configure Variables

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your configuration:

```hcl
# AWS Configuration
region = "us-east-1"

# EC2 Configuration
ami_id        = "ami-053b0d53c279acc90"  # Ubuntu 22.04 for us-east-1
instance_type = "t2.micro"

# Networking
vpc-cidr  = "10.0.0.0/16"
subnet_az = "us-east-1a"

# Security - UPDATE THESE
key_name         = "terraform-flask-key"
public_key       = "ssh-rsa AAAAB3... your-email@example.com"  # Your public key content
private_key_path = "~/.ssh/terraform_flask_key"
sg-name          = "terraform-flask-sg"
```

### Step 4: Validate Configuration

```bash
cd ..  # Return to project root
./scripts/validate.sh
```

Expected output:
- ✓ Prerequisites installed (Terraform or OpenTofu)
- ✓ AWS credentials configured
- ✓ Required variables defined
- ✓ Configuration valid and properly formatted

### Step 5: Deploy

```bash
./scripts/deploy.sh
```

The script will:
1. Detect and use Terraform or OpenTofu
2. Initialize the IaC tool
3. Validate configuration
4. Show deployment plan
5. Apply changes after confirmation
6. Display application URL

### Step 6: Access Your Application

After deployment completes (5-10 minutes), access your application:

```
http://<your-ec2-public-ip>
```

The URL is displayed in the output as `web_url`.

### Step 7: Cleanup

When finished, destroy all resources:

```bash
./scripts/destroy.sh
```

Type `destroy` when prompted to confirm.

## 📚 Detailed Documentation

For step-by-step guides, see the [docs](docs/) directory:

| Document | Description |
|----------|-------------|
| [setup.md](docs/setup.md) | Environment setup and prerequisites |
| [providers.md](docs/providers.md) | AWS provider configuration |
| [resources.md](docs/resources.md) | Detailed resource explanations |
| [variables.md](docs/variables.md) | Variable configuration guide |
| [flask-app.md](docs/flask-app.md) | Flask application details |
| [outputs.md](docs/outputs.md) | Output configuration |
| [deployment.md](docs/deployment.md) | Manual deployment steps |

## 🔧 Configuration Variables

### Required Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `region` | AWS region | `us-east-1` |
| `ami_id` | Ubuntu AMI ID | `ami-053b0d53c279acc90` |
| `key_name` | SSH key pair name | `terraform-flask-key` |
| `public_key` | Public SSH key content | `ssh-rsa AAAAB3...` |
| `sg-name` | Security group name | `terraform-flask-sg` |
| `subnet_az` | Availability zone | `us-east-1a` |

### Optional Variables (with defaults)

| Variable | Description | Default |
|----------|-------------|---------|
| `instance_type` | EC2 instance type | `t2.micro` |
| `vpc-cidr` | VPC CIDR block | `10.0.0.0/16` |
| `private_key_path` | Path to private key | `~/.ssh/id_rsa` |
| `ssh_user` | SSH username | `ubuntu` |
| `app_source_path` | Flask app path | `../app/app.py` |
| `template_source_path` | Template path | `../app/templates/index.html` |

## 🛠️ Manual Deployment (Alternative)
commands, use either `terraform` or `tofu`:

```bash
cd terraform

# Initialize (use 'tofu' if you have OpenTofu installed)
terraform init
# or
tofu init

# Review what will be created
terraform plan

# Deploy infrastructure
terraform apply

# View outputs
terraform output

# Destroy when done
terraform destroy
```

All scripts automatically detect and use either Terraform or OpenTofu.

### deploy.sh
Automated deployment with validation and user prompts.

**Features:**
- Auto-detects Terraform or OpenTofu
- Prerequisites checking
- Interactive plan review
- Automatic output display
- Error handling

**Usage:**
```bash
./scripts/deploy.sh
```

### validate.sh  
Pre-deployment validation and configuration checks.

**Validates:**
- Tool installations (Terraform or OpenTofu, AWS CLI)
- AWS credentials
- Required variables
- File existence
- Configuration syntax and formatting

**Usage:**
```bash
./scripts/validate.sh
```

### destroy.sh
Safe infrastructure teardown with confirmations.

**Features:**
- Double confirmation required
- Shows what will be destroyed
- Auto-approve after confirmation

**Usage:**
```bash
./scripts/destroy.sh
```

## ⚠️ Important Notes

### Before Deployment

1. **SSH Keys**: Generate SSH keys and add public key content to `terraform.tfvars`
2. **AMI ID**: Verify AMI ID matches your selected region
3. **AWS Costs**: EC2 instances incur charges (t2.micro eligible for free tier)
4. **Security Groups**: Default allows SSH/HTTP from anywhere (0.0.0.0/0)

### Security Considerations

⚠️ **Production Deployments Should:**
- Restrict SSH access to specific IP ranges
- Use AWS Systems Manager Session Manager instead of SSH
- Implement HTTPS with SSL/TLS certificates  
- Use AWS Secrets Manager for sensitive data
- Enable CloudWatch logging and monitoring
- Implement backup and disaster recovery
- Use private subnets with NAT Gateway
- Enable VPC Flow Logs

### Cost Management

💰 **AWS Resources Created:**
- 1x VPC (Free)
- 1x Subnet (Free)
- 1x Internet Gateway (Free)
- 1x Route Table (Free)
- 1x Security Group (Free)
- 1x EC2 t2.micro Instance ($0.0116/hour or Free Tier)
- 1x Public IP (Free)

**Estimated Cost:** ~$8.50/month (free if within AWS Free Tier limits)

**Always run `terraform destroy` when done testing!**

## 🐛 Troubleshooting

### Issue: "Neither Terraform nor OpenTofu is installed"

**Solution:**

Install either Terraform or OpenTofu (you only need one):

**Option 1: Install Terraform**
```bash
# macOS
brew tap hashicorp/tap
brew install hashicorp/tap/terraform

# Ubuntu/Debian
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```

**Option 2: Install OpenTofu (Open Source Alternative)**
```bash
# macOS
brew install opentofu

# Ubuntu/Debian
curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh | sh

# Manual install
# Download from https://opentofu.org/docs/intro/install
```

### Issue: Terraform apply fails with SSH timeout

**Possible Causes:**
- Security group doesn't allow SSH (port 22)
- Private key path is incorrect
- EC2 instance doesn't have public IP
- Network connectivity issues

**Solutions:**
```bash
# Verify security group
aws ec2 describe-security-groups --group-ids <sg-id>

# Check your private key path and permissions
ls -la ~/.ssh/terraform_flask_key
chmod 600 ~/.ssh/terraform_flask_key

# Verify EC2 has public IP
terraform output public_ip
```

### Issue: Application not accessible on port 80

**Possible Causes:**
- Security group doesn't allow HTTP (port 80)
- Flask app didn't start successfully
- Instance still provisioning

**Solutions:**
```bash
# Check provisioner logs in Terraform output
terraform apply | tee deployment.log

# SSH into instance to debug
ssh -i ~/.ssh/terraform_flask_key ubuntu@<public-ip>
ps aux | grep python

# Check if port 80 is listening
sudo netstat -tlnp | grep :80
```

### Issue: "Error: Invalid for_each argument"

**Cause:** Type mismatch in variable definitions

**Solution:**
```bash
# Validate Terraform configuration
terraform validate

# Check variable types match
terraform console
> var.vpc-cidr
```

### Issue: "Invalid AMI ID"

**Cause:** AMI IDs are region-specific

**Solution:**
```bash
# Find latest Ubuntu 22.04 AMI for your region
aws ec2 describe-images \
  --owners 099720109477 \
  --filters "Name=name,Values=ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*" \
  --query 'sort_by(Images, &CreationDate)[-1].ImageId' \
  --output text
```

### Issue: Permission denied (publickey)

**Cause:** SSH key mismatch or permissions issue

**Solution:**
```bash
# Ensure private key has correct permissions
chmod 600 ~/.ssh/terraform_flask_key

# Verify public key in terraform.tfvars matches your private key
ssh-keygen -y -f ~/.ssh/terraform_flask_key

# Test SSH connection
ssh -i ~/.ssh/terraform_flask_key -v ubuntu@<public-ip>
```

## 🧪 Testing

### Validate Infrastructure

```bash
# Run validation script
./scripts/validate.sh

# Manual Terraform validation
cd terraform
terraform validate
terraform fmt -check
terraform plan
```

### Test Flask Application Locally

```bash
# Automated test with virtual environment (recommended)
./scripts/test_local.sh

# This runs on http://localhost:8000 (avoids macOS port 5000 conflict)
# Opens browser to http://localhost:8000
```

**Note:** Port 8000 is used instead of 5000 to avoid conflicts with macOS AirPlay Receiver. The script uses `use_reloader=False` for compatibility with programmatic execution.

For manual testing, see [app/README.md](app/README.md).

### Verify Deployment

```bash
# Get application URL
cd terraform
terraform output web_url

# Test HTTP response
curl $(terraform output -raw web_url)

# Check EC2 instance status
aws ec2 describe-instances \
  --instance-ids $(terraform output -raw instance_id) \
  --query 'Reservations[0].Instances[0].State.Name'
```

## 🔄 Module Usage

The Terraform modules can be reused in other projects:

### Networking Module

```hcl
module "network" {
  source = "./modules/networking"
  
  project_name = "my-project"
  vpc_cidr     = "10.0.0.0/16"
  subnet_cidr  = "10.0.1.0/24"
  subnet_az    = "us-east-1a"
}
```

### Security Module

```hcl
module "security" {
  source = "./modules/security"
  
  project_name = "my-project"
  vpc_id       = module.network.vpc_id
  sg_name      = "my-sg"
  key_name     = "my-key"
  public_key   = var.public_key
}
```

### Compute Module

```hcl
module "web_server" {
  source = "./modules/compute"
  
  project_name      = "my-project"
  ami_id            = var.ami_id
  instance_type     = "t2.micro"
  key_name          = module.security.key_pair_name
  security_group_id = module.security.security_group_id
  subnet_id         = module.network.subnet_id
  ssh_user          = "ubuntu"
  private_key_path  = "~/.ssh/id_rsa"
  app_source_path   = "../app/app.py"
  template_source_path = "../app/templates/index.html"
}
```

## 🚀 Advanced Usage

### Multi-Environment Setup

Create environment-specific configurations:

```bash
terraform/
├── environments/
│   ├── dev/
│   │   └── terraform.tfvars
│   ├── staging/
│   │   └── terraform.tfvars
│   └── prod/
│       └── terraform.tfvars
```

Deploy to specific environment:

```bash
terraform apply -var-file="environments/dev/terraform.tfvars"
```

### Remote State Backend

Configure S3 backend for team collaboration:

```hcl
# terraform/backend.tf
terraform {
  backend "s3" {
    bucket         = "my-terraform-state"
    key            = "terraform-flask-deploy/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
```

### Customize Application

Edit [app/app.py](app/app.py) to modify the Flask application:

```python
from flask import Flask, render_template

app = Flask(__name__)/ OpenTofu | 1.0+ / 1.6

@app.route('/')
def home():
    return render_template('index.html')

# Add your own routes
@app.route('/api/health')
def health():
    return {'status': 'healthy'}

if __name__ == '__main__':
    app.run(debug=True, port=80, host='0.0.0.0')
```

## 📊 Project Statistics

- **Lines of Code**: ~800 (Terraform + Python)
- **Modules**: 3 (networking, security, compute)
- **Resources**: 8 resource types
- **Deployment Time**: 5-10 minutes
- **Destruction Time**: 2-5 minutes

## 🛣️ Roadmap & Future Enhancements

- [ ] Add Application Load Balancer for high availability
- [ ] Implement Auto Scaling Groups
- [ ] Add CloudWatch monitoring and alerting
- [ ] Implement HTTPS with ACM certificates
- [ ] Use RDS for database backend
- [ ] Add CloudFront CDN distribution
- [ ] Implement blue-green deployment
- [ ] Add CI/CD pipeline (GitHub Actions)
- [ ] Container-based deployment (ECS/EKS)
- [ ] Add backup and disaster recovery
- [ ] Implement infrastructure testing (Terratest)
- [ ] Add cost optimization recommendations

## 💻 Technologies Used

| Category | Technology | Version |
|----------|-----------|---------|
| **IaC** | Terraform | 1.0+ |
| **Cloud** | AWS | - |
| **Language** | Python | 3.x |
| **Framework** | Flask | 3.0+ |
| **OS** | Ubuntu | 22.04 LTS |
| **Shell** | Bash | - |

### AWS Services
- EC2 (Elastic Compute Cloud)
- VPC (Virtual Private Cloud)
- Security Groups
- Internet Gateway
- Route Tables

## 📖 Learning Resources

### Terraform
- [Official Terraform Documentation](https://www.terraform.io/docs)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

### AWS
- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS Free Tier](https://aws.amazon.com/free/)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

### Flask
- [Flask Documentation](https://flask.palletsprojects.com/)
- [Flask Tutorial](https://flask.palletsprojects.com/en/latest/tutorial/)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Contribution Guidelines

- Follow existing code style and formatting
- Update documentation for any changes
- Test changes thoroughly before submitting
- Add comments for complex logic
- Update README if adding new features

## 📝 License

This project is provided as-is for educational purposes. Feel free to use and modify as needed.

## 🙏 Acknowledgments

- Original architecture inspiration from [mathesh-me](https://github.com/mathesh-me)
- AWS and Terraform communities for excellent documentation
- Flask framework for simplicity and flexibility

## 📞 Support

If you encounter issues:

1. Check the [Troubleshooting](#-troubleshooting) section
2. Review [Documentation](docs/)
3. Search existing issues
4. Open a new issue with detailed information

## 📈 Changelog

### Version 2.0.0 (Current)
- ✨ Restructured to modular architecture
- ✨ Added helper scripts for automation
- ✨ Improved documentation
- ✨ Added validation script
- ✨ Created requirements.txt
- ✨ Enhanced security practices
- ✨ Added .gitignore

### Version 1.0.0
- Initial release with flat file structure
- Basic Terraform configuration
- Flask application deployment

---

**Made with ❤️ for the DevOps community**

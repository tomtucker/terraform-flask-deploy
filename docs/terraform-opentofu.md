# Terraform vs OpenTofu - Dual Compatibility Guide

This project supports both **Terraform** and **OpenTofu**. You only need to install one.

## What is OpenTofu?

OpenTofu is an open-source fork of Terraform, created by the Linux Foundation. It maintains full compatibility with Terraform while being truly open-source and community-driven.

### Key Differences

| Feature | Terraform | OpenTofu |
|---------|-----------|----------|
| **License** | BSL (Business Source License) | MPL 2.0 (Open Source) |
| **Governance** | HashiCorp | Linux Foundation |
| **Compatibility** | Standard | Terraform-compatible |
| **Command** | `terraform` | `tofu` |
| **State Files** | Compatible | Compatible |
| **Providers** | Official registry | Compatible registries |
| **Cost** | Free (Enterprise paid) | Free |

## Installation

### Install Terraform

**macOS:**
```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

**Ubuntu/Debian:**
```bash
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```

**Windows:**
Download from [terraform.io](https://www.terraform.io/downloads)

### Install OpenTofu

**macOS:**
```bash
brew install opentofu
```

**Ubuntu/Debian:**
```bash
curl --proto '=https' --tlsv1.2 -fsSL https://get.opentofu.org/install-opentofu.sh | sh
```

**Windows:**
```powershell
choco install opentofu
```

**Manual Installation:**
Download from [opentofu.org](https://opentofu.org/docs/intro/install)

## How Project Detects Which Tool to Use

All scripts automatically detect which tool is installed:

1. **Checks for OpenTofu first** - If `tofu` command exists, uses OpenTofu
2. **Falls back to Terraform** - If `terraform` command exists, uses Terraform
3. **Reports error** - If neither is installed

### Detection Logic

```bash
# From deploy.sh, destroy.sh, validate.sh
if command -v tofu &> /dev/null; then
    TF_CMD="tofu"
    TF_NAME="OpenTofu"
elif command -v terraform &> /dev/null; then
    TF_CMD="terraform"
    TF_NAME="Terraform"
else
    echo "Error: Neither Terraform nor OpenTofu is installed"
    exit 1
fi
```

## Command Equivalence

All commands work identically between the two tools:

| Terraform | OpenTofu | Purpose |
|-----------|----------|---------|
| `terraform init` | `tofu init` | Initialize working directory |
| `terraform plan` | `tofu plan` | Show execution plan |
| `terraform apply` | `tofu apply` | Apply changes |
| `terraform destroy` | `tofu destroy` | Destroy infrastructure |
| `terraform validate` | `tofu validate` | Validate configuration |
| `terraform fmt` | `tofu fmt` | Format code |
| `terraform output` | `tofu output` | Show outputs |
| `terraform state` | `tofu state` | Manage state |

## Using Scripts (Recommended)

The helper scripts automatically use the correct tool:

```bash
# These work with either Terraform or OpenTofu
./scripts/validate.sh
./scripts/deploy.sh
./scripts/destroy.sh
```

## Manual Usage

You can also run commands manually:

```bash
cd terraform

# If you have Terraform installed
terraform init
terraform plan
terraform apply

# If you have OpenTofu installed
tofu init
tofu plan
tofu apply
```

## State File Compatibility

Both tools use the same state file format:
- `terraform.tfstate` - Works with both tools
- State files are interchangeable between Terraform and OpenTofu

**Recommendation:** Stick with one tool for a given project to avoid confusion.

## Configuration Files

All configuration files work with both tools:
- `*.tf` files - No changes needed
- `terraform.tfvars` - Compatible (name stays the same)
- `terraform {}` block - Compatible (block name is same for both)

## Migration Between Tools

### From Terraform to OpenTofu

```bash
# Your existing state works as-is
tofu init
tofu plan
# No migration needed!
```

### From OpenTofu to Terraform

```bash
# Your existing state works as-is
terraform init
terraform plan
# No migration needed!
```

## Which Should You Choose?

### Choose Terraform if:
- ✅ You're already using Terraform
- ✅ Your team standardizes on Terraform
- ✅ You prefer using HashiCorp's official tool
- ✅ You need HashiCorp Enterprise features

### Choose OpenTofu if:
- ✅ You prefer open-source tools
- ✅ You want community-driven development
- ✅ You're concerned about licensing changes
- ✅ You want to support open-source infrastructure

### Either Works Great If:
- ✅ You're starting a new project
- ✅ You want infrastructure as code
- ✅ You need AWS automation
- ✅ You value compatibility and flexibility

## Troubleshooting

### Both Terraform and OpenTofu Installed

If both are installed, OpenTofu takes precedence in our scripts. To force Terraform:

```bash
# Temporarily rename tofu
sudo mv /usr/local/bin/tofu /usr/local/bin/tofu.backup

# Or uninstall OpenTofu
brew uninstall opentofu  # macOS
sudo apt remove opentofu  # Ubuntu
```

### Version Conflicts

Check versions:
```bash
terraform version
tofu version
```

Minimum required versions:
- Terraform: 1.0+
- OpenTofu: 1.6+

## Additional Resources

### Terraform
- [Official Documentation](https://www.terraform.io/docs)
- [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Community Forum](https://discuss.hashicorp.com/c/terraform-core)

### OpenTofu
- [Official Documentation](https://opentofu.org/docs)
- [Migration Guide](https://opentofu.org/docs/intro/migration)
- [GitHub Repository](https://github.com/opentofu/opentofu)
- [Community Slack](https://opentofucommunity.slack.com)

## Conclusion

This project's dual compatibility gives you the flexibility to choose the tool that best fits your needs without changing any code. The scripts handle everything automatically!

**Recommendation:** Just pick one tool and start deploying. You can always switch later if needed.

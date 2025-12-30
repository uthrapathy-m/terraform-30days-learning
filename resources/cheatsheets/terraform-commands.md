# Terraform Commands Cheatsheet

## 🚀 Essential Commands

### Initialization & Setup

```bash
# Initialize Terraform (download providers, setup backend)
terraform init

# Initialize and upgrade provider versions
terraform init -upgrade

# Initialize without backend
terraform init -backend=false
```

### Validation & Formatting

```bash
# Validate configuration syntax
terraform validate

# Format Terraform files (auto-fix formatting)
terraform fmt

# Format and show differences
terraform fmt -diff

# Format recursively in subdirectories
terraform fmt -recursive
```

### Planning & Preview

```bash
# Show execution plan
terraform plan

# Save plan to file
terraform plan -out=tfplan

# Plan and show all details
terraform plan -detailed-exitcode

# Plan for specific resource
terraform plan -target=aws_instance.web

# Plan with variable file
terraform plan -var-file="prod.tfvars"
```

### Apply & Deploy

```bash
# Apply changes (asks for confirmation)
terraform apply

# Apply without confirmation prompt
terraform apply -auto-approve

# Apply from saved plan
terraform apply tfplan

# Apply targeting specific resource
terraform apply -target=aws_instance.web

# Apply with inline variable
terraform apply -var="instance_type=t2.micro"

# Apply with variable file
terraform apply -var-file="prod.tfvars"
```

### Destroy & Cleanup

```bash
# Destroy all resources (asks for confirmation)
terraform destroy

# Destroy without confirmation
terraform destroy -auto-approve

# Destroy specific resource
terraform destroy -target=aws_instance.web

# Destroy with variable file
terraform destroy -var-file="prod.tfvars"
```

### State Management

```bash
# List all resources in state
terraform state list

# Show details of specific resource
terraform state show aws_instance.web

# Remove resource from state (doesn't delete actual resource)
terraform state rm aws_instance.web

# Move resource in state
terraform state mv aws_instance.web aws_instance.web_server

# Pull current state
terraform state pull

# Push state (use with caution!)
terraform state push

# Replace provider in state
terraform state replace-provider hashicorp/aws registry.terraform.io/hashicorp/aws
```

### Workspace Management

```bash
# List workspaces
terraform workspace list

# Show current workspace
terraform workspace show

# Create new workspace
terraform workspace new dev

# Switch workspace
terraform workspace select dev

# Delete workspace
terraform workspace delete dev
```

### Output & Variables

```bash
# Show all outputs
terraform output

# Show specific output
terraform output instance_ip

# Show output in JSON format
terraform output -json
```

### Import & Refresh

```bash
# Import existing resource into state
terraform import aws_instance.web i-1234567890abcdef0

# Refresh state (update state with real infrastructure)
terraform refresh

# Refresh and show differences
terraform plan -refresh-only
```

### Provider & Module Management

```bash
# Show provider requirements
terraform providers

# Show provider schemas
terraform providers schema -json

# Lock provider versions
terraform providers lock

# Download modules
terraform get

# Update modules
terraform get -update
```

### Graph & Visualization

```bash
# Generate dependency graph
terraform graph

# Generate graph and visualize with Graphviz
terraform graph | dot -Tpng > graph.png
```

### Debugging & Troubleshooting

```bash
# Enable debug logging
export TF_LOG=DEBUG
terraform apply

# Log to file
export TF_LOG=DEBUG
export TF_LOG_PATH=./terraform.log
terraform apply

# Show Terraform version
terraform version

# Show help for any command
terraform <command> -help
```

### Configuration & Console

```bash
# Open Terraform console (interactive REPL)
terraform console

# Test expressions in console
# Example: type `var.instance_type` and press Enter

# Unlock state (if locked after crash)
terraform force-unlock <lock-id>
```

## 🎯 Useful Command Combinations

### Complete Deployment Workflow
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

### Safe Destroy Workflow
```bash
terraform plan -destroy -out=destroy-plan
terraform show destroy-plan
terraform apply destroy-plan
```

### Working with Multiple Environments
```bash
# Development
terraform workspace select dev
terraform apply -var-file="dev.tfvars"

# Production
terraform workspace select prod
terraform apply -var-file="prod.tfvars"
```

### State Backup Before Changes
```bash
terraform state pull > backup.tfstate
terraform apply
```

## 🔧 Environment Variables

```bash
# Logging
export TF_LOG=DEBUG|INFO|WARN|ERROR
export TF_LOG_PATH=./terraform.log

# Input variables
export TF_VAR_instance_type=t2.micro
export TF_VAR_region=us-east-1

# Disable color output
export TF_CLI_ARGS="-no-color"

# Workspace
export TF_WORKSPACE=dev

# Data directory
export TF_DATA_DIR=.terraform
```

## 📝 Command Flags Reference

### Common Flags (Work with Multiple Commands)

| Flag | Description |
|------|-------------|
| `-help` | Show help for command |
| `-version` | Show Terraform version |
| `-chdir=DIR` | Change working directory |
| `-var='key=value'` | Set variable value |
| `-var-file=FILE` | Load variables from file |
| `-no-color` | Disable colored output |
| `-json` | Output in JSON format |

### Plan-Specific Flags

| Flag | Description |
|------|-------------|
| `-out=FILE` | Save plan to file |
| `-refresh=false` | Skip refresh of state |
| `-target=RESOURCE` | Target specific resource |
| `-detailed-exitcode` | Return detailed exit code |
| `-destroy` | Create destroy plan |

### Apply-Specific Flags

| Flag | Description |
|------|-------------|
| `-auto-approve` | Skip confirmation prompt |
| `-backup=PATH` | Path to backup state file |
| `-lock=false` | Don't lock state |
| `-parallelism=N` | Limit concurrent operations |

## 🎨 Aliases for Faster Workflow

Add these to your `.bashrc` or `.zshrc`:

```bash
# Basic alias
alias tf='terraform'

# Common workflows
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfv='terraform validate'
alias tff='terraform fmt -recursive'

# Combined workflows
alias tfip='terraform init && terraform plan'
alias tfipa='terraform init && terraform plan && terraform apply'
alias tffv='terraform fmt -recursive && terraform validate'
```

## 🔍 Quick Tips

1. **Always run `terraform plan` before `apply`**
2. **Use `-out` flag to save plans**: `terraform plan -out=tfplan`
3. **Format before committing**: `terraform fmt -recursive`
4. **Target specific resources for testing**: `-target=resource.name`
5. **Use workspaces for environments**: `terraform workspace select prod`
6. **Back up state before major changes**: `terraform state pull > backup.tfstate`
7. **Enable debug logs for troubleshooting**: `export TF_LOG=DEBUG`
8. **Use variable files for different environments**: `-var-file="prod.tfvars"`

---

**Last Updated**: December 30, 2025  
**Terraform Version**: 1.13.3

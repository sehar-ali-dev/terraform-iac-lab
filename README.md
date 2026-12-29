# Terraform IaC Lab (roadmap.sh)

Infrastructure as Code (IaC) project built with **Terraform** using the DigitalOcean provider to create and manage a Droplet on DigitalOcean cloud.

## What It Does
- Creates an Ubuntu 22.04 Droplet on DigitalOcean
- Configures SSH access with your public key
- Provides public IP address for the droplet
- Uses Ansible to configure the server with:
  - Nginx web server
  - Essential packages (curl, git, vim)
  - Custom welcome page
- Outputs droplet IP and name

## Prerequisites
- Terraform installed
- DigitalOcean account with API token
- SSH key pair generated (for SSH access)
- Ansible installed (for configuration)

## Setup

### 1. Generate SSH Key (if not already)
```bash
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

### 2. Get DigitalOcean API Token
- Go to: https://cloud.digitalocean.com/account/api/tokens
- Generate a new Personal Access Token
- Save it securely

### 3. Configure Terraform Variables
```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and add your DigitalOcean API token
```

## How to Run

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Review the plan
```bash
terraform plan -var-file="terraform.tfvars"
```

### 3. Apply the configuration
```bash
terraform apply -var-file="terraform.tfvars"
```

### 4. SSH into the Droplet
After Terraform completes, SSH into your droplet:
```bash
ssh root@<droplet_ip>
```

### 5. Configure with Ansible (Stretch Goal)
Update `inventory.ini` with your droplet IP, then run:
```bash
ansible-playbook -i inventory.ini playbook.yml
```

### 6. Access the configured droplet
Open your browser and navigate to: `http://<droplet_ip>`

### 7. Clean up (optional)
```bash
terraform destroy -var-file="terraform.tfvars"
```

## Project Structure
- `main.tf` - Terraform configuration with DigitalOcean provider
- `playbook.yml` - Ansible playbook for server configuration
- `inventory.ini` - Ansible inventory file
- `terraform.tfvars.example` - Example variables file
- `.gitignore` - Git ignore patterns for Terraform/Ansible

## Stretch Goal
✅ Ansible integration for automated server configuration

## Project URL
https://roadmap.sh/projects/iac-digitalocean

## Repository
https://github.com/sehar-ali-dev/terraform-iac-lab
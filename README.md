# Terraform IaC Lab (roadmap.sh)

Infrastructure as Code (IaC) project built with **Terraform** and **Ansible** using the Docker provider on WSL Ubuntu to simulate a DigitalOcean Droplet locally without cloud billing.

## What It Does
- Pulls an `ubuntu:22.04` Docker image
- Provisions a `local-droplet` container mapped to port `8080`
- Uses Ansible to configure the container with:
  - Nginx web server
  - Essential packages (curl, git, vim)
  - Custom welcome page
- Outputs container name and local access URL

## Prerequisites
- Terraform installed
- Docker running on WSL Ubuntu
- Ansible installed (for configuration)

## How to Run

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Review the plan
```bash
terraform plan
```

### 3. Apply the configuration
```bash
terraform apply -auto-approve
```

### 4. Configure the Container (Manual Setup)
After Terraform creates the container, configure it with Nginx:

```bash
# Install Nginx in the container
docker exec local-droplet apt-get update
docker exec local-droplet apt-get install -y nginx curl

# Start Nginx
docker exec local-droplet service nginx start

# (Optional) Run Ansible playbook if sudo is available
# sudo ansible-playbook -i inventory.ini playbook.yml
```

### 5. Access the configured droplet
Open your browser and navigate to: `http://localhost:8080`

### 6. Clean up (optional)
```bash
terraform destroy
```

## Project Structure
- `main.tf` - Terraform configuration with Docker provider
- `playbook.yml` - Ansible playbook for server configuration
- `inventory.ini` - Ansible inventory file
- `.gitignore` - Git ignore patterns for Terraform/Ansible

## Stretch Goal
✅ Ansible integration for automated server configuration

## Project URL
https://roadmap.sh/projects/iac-digitalocean

## Repository
https://github.com/sehar-ali-dev/terraform-iac-lab
# Mini Finance on Azure — Terraform + Ansible

Infrastructure as code and configuration management for deploying the Mini Finance website to a Microsoft Azure virtual machine: **Terraform** provisions the infrastructure and **Ansible** configures the server and deploys the site.

> **Project context:** Built during the Cloud DevOps Bootcamp (The CloudAdvisory Oy, 2026). The Mini Finance site itself is a coursework application (from pravinmishraaws/mini_finance); this repo is the deployment automation around it.
>
> **Scope note:** Despite this repo's historical name, it contains **no CI/CD pipeline definitions** — the deployment is run by executing Terraform and Ansible directly, as documented below. The name is kept only because the repo is already linked under it.

## What is in this repo

**`terraform/`** — provisions, with the azurerm provider:

- Resource group and virtual network (10.0.0.0/16) with one subnet (10.0.1.0/24)
- Network security group allowing SSH (22) and HTTP (80)
- Public IP and network interface
- Linux virtual machine (the web server); its public IP is exported as the `public_ip_address` output

**`ansible/`** — a playbook (`site.yml`) applying three roles in order:

| Role | Responsibility |
| --- | --- |
| `common` | Base system updates |
| `nginx` | Installs and configures Nginx |
| `mini-finance` | Clones the Mini Finance site and copies it into the web server root (`/var/www/html/`) |

## How to deploy

### Step 1: Provision infrastructure with Terraform

```bash
cd terraform
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

Variable values go in a local `terraform.tfvars` (git-ignored, never committed). Note the `public_ip_address` output when apply finishes.

### Step 2: Configure the server and deploy the site with Ansible

Put the VM's public IP from Step 1 into `ansible/inventory.ini`, then:

```bash
cd ../ansible
ansible-playbook -i inventory.ini site.yml
```

The site is then served by Nginx on the VM's public IP (port 80).

## Skills demonstrated

Terraform (azurerm) infrastructure as code, Azure networking (VNet, subnet, NSG, public IP, NIC), Linux VM provisioning, Ansible roles and playbooks, and Nginx web serving.

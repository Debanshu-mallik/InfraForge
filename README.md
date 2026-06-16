# InfraForge

> Infrastructure as Code (IaC) project that automates Linux server provisioning, configuration, hardening, and application deployment using Terraform, VirtualBox, and Ansible.

---

## Overview

InfraForge demonstrates a complete DevOps workflow by combining infrastructure provisioning with configuration management.

The project provisions Ubuntu virtual machines using Terraform and VirtualBox, then uses Ansible to automate server configuration, SSH hardening, firewall management, package installation, and web application deployment.

---

## Features

* Infrastructure provisioning with Terraform
* Virtual machine management using VirtualBox
* Ansible control-node and managed-node architecture
* SSH key-based authentication
* Linux server configuration automation
* Nginx web server deployment
* UFW firewall configuration
* SSH hardening
* Deployment user provisioning
* Verification and validation playbooks
* Idempotent infrastructure management

---

## Architecture

<img src="docs/diagrams/InfraForge-Architecture.png" width="100%">

Detailed documentation:

* [Architecture Documentation](docs/architecture.md)

---

## Project Workflow

<img src="docs/diagrams/InfraForge-Workflow.png" width="100%">

This workflow demonstrates the complete automation lifecycle:

1. Terraform provisions infrastructure.
2. VirtualBox creates and manages virtual machines.
3. SSH establishes secure trust between nodes.
4. Ansible configures the target system.
5. Security controls are applied.
6. Nginx is deployed and configured.
7. A sample application is deployed.
8. Verification tasks validate the environment.

---

## Technology Stack

| Category                 | Technology    |
| ------------------------ | ------------- |
| Infrastructure as Code   | Terraform     |
| Virtualization           | VirtualBox    |
| Operating System         | Ubuntu Server |
| Configuration Management | Ansible       |
| Web Server               | Nginx         |
| Security                 | OpenSSH, UFW  |
| Version Control          | Git           |

---

## Repository Structure

```text
InfraForge/
├── ansible/
│   ├── playbooks/
│   ├── roles/
│   ├── ansible.cfg
│   ├── inventory.ini.example
│
├── docs/
│   ├── Diagrams/
│   ├── screenshots/
│   ├── architecture.md
│   ├── terraform-workflow.md
│   ├── ansible-workflow.md
│   └── troubleshooting.md
│
├── scripts/
│
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
│
├── .gitignore
└── README.md
```

---

## Getting Started

### Clone the Repository

```bash
git clone https://github.com/<your-username>/infraforge.git
cd infraforge
```

### Configure Terraform

Create a local Terraform configuration file:

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
```

Update the values for your environment.

### Configure Ansible

Create a local inventory file:

```bash
cp ansible/inventory.ini.example ansible/inventory.ini
```

Update the target host details.

---

## Terraform Workflow

Terraform is responsible for infrastructure provisioning and VM lifecycle management.

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Detailed documentation:

* [Terraform Workflow](docs/terraform-workflow.md)

---

## Ansible Workflow

Verify connectivity:

```bash
ansible all -i inventory.ini -m ping
```

Execute the playbook:

```bash
ansible-playbook playbooks/site.yml
```

Detailed documentation:

* [Ansible Workflow](docs/ansible-workflow.md)

---

## Implemented Automation

### Infrastructure Provisioning

* Virtual machine creation
* CPU and memory allocation
* Virtual disk management
* ISO attachment
* Network configuration

### Configuration Management

* Package installation
* Service management
* User provisioning
* Firewall configuration

### Security

* SSH key-based authentication
* Root login disabled
* Password authentication disabled
* UFW firewall enforcement

### Application Deployment

* Nginx installation
* Automated deployment of a sample web application
* Service verification and health checks

---

## Ansible Roles

| Role          | Purpose                                                |
| ------------- | ------------------------------------------------------ |
| common        | Install Git and Python, update package cache           |
| nginx         | Install and configure Nginx, deploy sample application |
| security      | Create deployment user and configure firewall          |
| ssh_hardening | Disable root login and password authentication         |
| verification  | Validate installed services and packages               |

---

## Deployment Verification

The deployed application is served through Nginx and validated through automated verification tasks.

### Terraform Provisioning

<img src="docs/screenshots/terraform-apply.png" width="100%">

### Ansible Configuration

<img src="docs/screenshots/Ansible-playbook-success.png" width="100%">

### Application Deployment

<img src="docs/screenshots/infraforge-webpage.png" width="100%">

---

## Documentation

| Document              | Description                        |
| --------------------- | ---------------------------------- |
| architecture.md       | Infrastructure design and topology |
| terraform-workflow.md | Terraform provisioning workflow    |
| ansible-workflow.md   | Configuration management workflow  |
| troubleshooting.md    | Common issues and resolutions      |

---

## Learning Outcomes

This project demonstrates practical experience with:

* Infrastructure as Code (IaC)
* Configuration Management
* Linux Administration
* Virtualization
* Networking
* SSH Security
* Automation and Orchestration
* DevOps Fundamentals

---

## Future Enhancements

* Multi-node deployments
* Dynamic Ansible inventory
* CI/CD pipeline integration
* Monitoring and observability stack
* Containerized application deployment

---

## License

This project is intended for educational, portfolio, and learning purposes.

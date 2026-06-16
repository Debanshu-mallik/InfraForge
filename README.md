# InfraForge

> Infrastructure as Code (IaC) project that automates Linux server provisioning, configuration, hardening, and application deployment using Terraform, VirtualBox, and Ansible.

## Overview

InfraForge demonstrates a complete DevOps workflow by combining infrastructure provisioning with configuration management.

The project provisions Ubuntu virtual machines using Terraform and VirtualBox, then uses Ansible to automate server configuration, security hardening, firewall management, package installation, and web application deployment.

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

```text
Windows Host
│
├── Terraform
│      │
│      ▼
│  VirtualBox
│
├── infraforge-dev
│     (Ansible Control Node)
│            │
│            │ SSH Key Authentication
│            ▼
└── infraforge-vm
      (Managed Node)
            │
            ▼
       Nginx Web Server
```

Detailed architecture documentation:

* [Architecture](docs/architecture.md)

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
│   ├── inventory.ini.example
│   ├── ansible.cfg
│   ├── playbooks/
│   └── roles/
│
├── docs/
│   ├── architecture.md
│   ├── terraform-workflow.md
│   ├── ansible-workflow.md
│   └── troubleshooting.md
│
├── scripts/
│
├── terraform/
│   ├── main.tf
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

Update values as needed.

### Configure Ansible

Create a local inventory file:

```bash
cp ansible/inventory.ini.example ansible/inventory.ini
```

Update the target host information.

---

## Terraform Workflow

Terraform is responsible for infrastructure provisioning and VM lifecycle management.

### Initialize

```bash
terraform init
```

### Validate

```bash
terraform validate
```

### Plan

```bash
terraform plan
```

### Apply

```bash
terraform apply
```

Detailed documentation:

* [Terraform Workflow](docs/terraform-workflow.md)

---

## Ansible Workflow

Ansible is responsible for server configuration, security hardening, and application deployment.

### Verify Connectivity

```bash
ansible all -i inventory.ini -m ping
```

### Execute Playbook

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

The deployed Nginx application serves a custom landing page:

```html
<h1>InfraForge Deployment Successful</h1>
```

Verification tasks confirm:

* Git installation
* Python installation
* Nginx service status
* SSH connectivity
* Firewall configuration

Example verification output:

```text
git version 2.53.0
Python 3.14.4
nginx.service: running
```

---

## Screenshots

### Terraform Provisioning

> Add screenshot here

```text
docs/screenshots/terraform-apply.png
```

### Ansible Configuration

> Add screenshot here

```text
docs/screenshots/ansible-playbook-success.png
```

### Application Deployment

> Add screenshot here

```text
docs/screenshots/infraforge-webpage.png
```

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

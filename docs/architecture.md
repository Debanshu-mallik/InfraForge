# Infrastructure Architecture

## Overview

InfraForge implements a local Infrastructure as Code (IaC) environment using Terraform, VirtualBox, Ubuntu Server, and Ansible.

## Architecture Diagram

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

## Components

### Windows Host

* Terraform execution environment
* VirtualBox hypervisor
* Source code repository

### infraforge-dev

* Ubuntu Server
* Ansible Control Node
* SSH key management
* Playbook execution

### infraforge-vm

* Ubuntu Server
* Managed target node
* Nginx web server
* Firewall configuration
* Deployment target

## Networking

* NAT networking for internet access
* Internal network for VM-to-VM communication
* SSH key-based authentication between nodes

# Ansible Workflow

## Purpose

Ansible automates configuration management and application deployment.

## Roles

### Common

* Update package cache
* Install Git
* Install Python

### Nginx

* Install Nginx
* Enable Nginx service
* Deploy sample web application

### Security

* Create deployment user
* Install and configure UFW
* Configure firewall rules

### SSH Hardening

* Disable root login
* Disable password authentication
* Enforce key-based authentication

### Verification

* Verify Git installation
* Verify Python installation
* Verify Nginx status

## Inventory

```ini
[infraforge]
infraforge-vm ansible_host=192.168.56.20 ansible_user=ubuntu
```

## Connectivity Test

```bash
ansible all -i inventory.ini -m ping
```

## Playbook Execution

```bash
ansible-playbook playbooks/site.yml
```

## Idempotency

Repeated playbook executions should result in minimal or zero changes.

# Troubleshooting

## Multipass Issues

### Hyper-V Not Available

Problem:

```text
Hyper-V is not available on this edition of Windows.
```

Resolution:

* Switched from Multipass to VirtualBox-based infrastructure.

---

## SSH Issues

### Host Key Verification Failed

Problem:

```text
Host key verification failed.
```

Resolution:

```bash
ssh-keygen -R <host>
```

Reconnect and accept the new key.

---

## Ansible Issues

### Inventory Parsing Failure

Problem:

```text
Unable to parse inventory source
```

Resolution:

* Verify inventory syntax.
* Verify inventory file path.

### SSH Authentication Failure

Problem:

```text
Permission denied (publickey,password)
```

Resolution:

```bash
ssh-copy-id user@host
```

Verify SSH key installation.

### Sudo Authentication Required

Problem:

```text
sudo: interactive authentication is required
```

Resolution:

Add:

```text
ubuntu ALL=(ALL) NOPASSWD:ALL
```

to sudoers using:

```bash
sudo visudo
```

---

## Networking Issues

### VM Communication Failure

Resolution:

* Verify internal network configuration.
* Verify assigned IP addresses.
* Verify SSH service status.

## Verification Commands

```bash
ansible all -i inventory.ini -m ping

systemctl status ssh

systemctl status nginx

curl http://<server-ip>
```

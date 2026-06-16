resource "null_resource" "create_vm" {

  triggers = {
    vm_name = var.dev_vm_name
  }

  provisioner "local-exec" {

    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" createvm `
      --name "${var.dev_vm_name}" `
      --ostype Ubuntu_64 `
      --basefolder "${var.vm_path}" `
      --register
    EOT

  }
}

resource "null_resource" "configure_vm" {

  depends_on = [
    null_resource.create_vm
  ]

  provisioner "local-exec" {

    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" modifyvm `
      "${var.dev_vm_name}" `
      --memory ${var.memory} `
      --cpus ${var.cpus} `
      --nic1 nat
    EOT

  }
}

resource "null_resource" "create_disk" {

  depends_on = [
    null_resource.configure_vm
  ]

  provisioner "local-exec" {

    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" createmedium disk `
      --filename "J:/VM/${var.dev_vm_name}/${var.dev_vm_name}.vdi" `
      --size ${var.disk_size}
    EOT

  }
}

resource "null_resource" "attach_storage" {

  depends_on = [
    null_resource.create_disk
  ]

  provisioner "local-exec" {

    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT

      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" storagectl `
      "${var.dev_vm_name}" `
      --name "SATA Controller" `
      --add sata

      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" storageattach `
      "${var.dev_vm_name}" `
      --storagectl "SATA Controller" `
      --port 0 `
      --device 0 `
      --type hdd `
      --medium "J:/VM/${var.dev_vm_name}/${var.dev_vm_name}.vdi"

      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" storageattach `
      "${var.dev_vm_name}" `
      --storagectl "SATA Controller" `
      --port 1 `
      --device 0 `
      --type dvddrive `
      --medium "${var.iso_path}"

    EOT

  }
}

resource "null_resource" "start_vm" {

  depends_on = [
    null_resource.attach_storage
  ]

  provisioner "local-exec" {

    interpreter = ["PowerShell", "-Command"]

    command = <<-EOT
      & "C:/Program Files/Oracle/VirtualBox/VBoxManage.exe" startvm `
      "${var.dev_vm_name}"
    EOT

  }
}
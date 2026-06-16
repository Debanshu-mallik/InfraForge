variable "dev_vm_name" {
  type    = string
  default = "infraforge-dev"
}

variable "memory" {
  type    = number
  default = 2048
}

variable "cpus" {
  type    = number
  default = 2
}

variable "disk_size" {
  type    = number
  default = 20000
}

variable "vm_path" {
  type    = string
  default = "J:/VM"
}

variable "iso_path" {
  type = string
}
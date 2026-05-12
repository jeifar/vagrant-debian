variable "vm_name" {
  type    = string
  default = "debian"
}

variable "source_iso" {
  type    = string
  default = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-arm64.qcow2"
}

variable "disk_size" {
  type    = string
  default = "10G"
}

variable "cpus" {
  type    = number
  default = 1
}

variable "memory" {
  type    = number
  default = 512
}

variable "username" {
  type    = string
  default = "vagrant"
}

variable "password" {
  type    = string
  default = "vagrant"
}

variable "output_dir" {
  type    = string
  default = "output"
}

variable "http_dir" {
  type    = string
  default = "http"
}

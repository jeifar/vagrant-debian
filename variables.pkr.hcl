variable "vm_name" {
  description = "Name of the virtual machine image to build."
  type        = string
  default     = "debian"
}

variable "source_iso" {
  description = "URL of the Debian cloud image used as the build source."
  type        = string
  default     = "https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-arm64.qcow2"
}

variable "disk_size" {
  description = "Size of the VM disk image."
  type        = string
  default     = "10G"
}

variable "cpus" {
  description = "Number of virtual CPUs assigned to the VM."
  type        = number
  default     = 1
}

variable "memory" {
  description = "Amount of RAM allocated to the VM in megabytes."
  type        = number
  default     = 512
}

variable "username" {
  description = "Default username created for the VM."
  type        = string
  default     = "vagrant"
}

variable "password" {
  description = "Password for the default VM user."
  type        = string
  default     = "vagrant"
}

variable "http_dir" {
  description = "Directory where the Cloud Init files (and ISO) are hosted."
  type        = string
  default     = "http"
}

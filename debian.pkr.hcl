source "qemu" "debian" {
  iso_url      = var.source_iso
  iso_checksum = "none"

  vm_name          = var.vm_name
  output_directory = var.output_dir

  disk_size  = var.disk_size
  disk_image = true
  format     = "qcow2"

  qemu_binary  = "qemu-system-aarch64"
  machine_type = "virt"
  accelerator  = "hvf"
  cpu_model    = "host"
  cpus         = var.cpus
  memory       = var.memory

  qemuargs = [
    ["-bios", "/opt/homebrew/share/qemu/edk2-aarch64-code.fd"],
    ["-cdrom", "${path.root}/http/seed.iso"],
    ["-device", "virtio-net-pci,netdev=user.0"],
    ["-device", "virtio-gpu-pci"],
    ["-device", "usb-ehci"],
    ["-device", "usb-kbd"],
    ["-device", "usb-tablet"],
    ["-boot", "menu=off"],
    ["-nographic"],
  ]

  net_device        = "virtio-net-pci"
  disk_interface    = "virtio"
  boot_wait         = "5s"
  boot_key_interval = "100ms"
  shutdown_command  = "sudo /usr/sbin/shutdown -h now"

  http_directory = var.http_dir
  communicator   = "ssh"
  ssh_username   = var.username
  ssh_password   = var.password
  ssh_timeout    = "10m"
  ssh_port       = 22
  headless       = true
}

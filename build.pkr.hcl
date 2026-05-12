build {
  description = "Debian 13 (Trixie) VagrantBox Builder"
  sources     = ["source.qemu.debian"]

  provisioner "shell" {
    inline = [
      "echo 'Waiting for cloud-init to complete...'",
      "sudo cloud-init status --wait",
      "echo 'cloud-init complete'"
    ]
  }

  provisioner "ansible-local" {
    playbook_file = "./playbook.yml"
  }

  post-processor "vagrant" {
    output = "debian-arm64.box"
  }
}


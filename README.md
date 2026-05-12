# Vagrant Debian

I really didn't like the way that some vagrantboxes are built and some others don't basically have any sort of resource whatsoever. I decided to build my own for Apple Silicon computers.

## Requirements

- MacOS (Apple Silicon)
- Binaries specified on the Makefile

## Usage

### Info

Just run the commands on the makefile:

```shell
$ make
Builds a Debian 13 (Trixie) VagrantBox image from the latest cloud image available
The following commands are available:
 - mkiso        : Creates the cloud config ISO from the user-data and meta-data provided
 - build        : Builds the Debian VagrantBox image
 - clean        : Cleans all the outputs including the Cloud Config ISO and the VagrantBox
```

### Check Requirements

```shell
$ make check
Checking dependencies are installed..
All dependencies found!
Formatting HCL files..
Pulling the required modules..
All set!
```

### Building

```shell
$ make build

...

==> qemu.debian: Gracefully halting virtual machine...
==> qemu.debian: Converting hard drive...
==> qemu.debian: Running post-processor:  (type vagrant)
==> qemu.debian (vagrant): Creating a dummy Vagrant box to ensure the host system can create one correctly
==> qemu.debian (vagrant): Creating Vagrant box for 'libvirt' provider
==> qemu.debian (vagrant): Copying from artifact: output/debian
==> qemu.debian (vagrant): Compressing: Vagrantfile
==> qemu.debian (vagrant): Compressing: box_0.img
==> qemu.debian (vagrant): Compressing: metadata.json
Build 'qemu.debian' finished after 2 minutes 4 seconds.

==> Wait completed after 2 minutes 4 seconds

==> Builds finished. The artifacts of successful builds are:
--> qemu.debian: 'libvirt' provider box: debian-arm64.box
```

### Importing the image

Once successfully built, just import the image via vagrant. Use the `Vagrantfile` provided for testing.

```shell
$ vagrant box add debian debian-arm64.box
==> box: Box file was not detected as metadata. Adding it directly...
==> box: Adding box 'debian' (v0) for provider: (arm64)
    box: Unpacking necessary files from: file:///tmp/vagrant-debian/debian-arm64.box
==> box: Successfully added box 'debian' (v0) for '(arm64)'!

$ vagrant box list
debian                 (libvirt, 0, (arm64))
```

---

## Packer Variables

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_cpus"></a> [cpus](#input\_cpus) | Number of virtual CPUs assigned to the VM. | `number` | `1` | no |
| <a name="input_disk_size"></a> [disk\_size](#input\_disk\_size) | Size of the VM disk image. | `string` | `"10G"` | no |
| <a name="input_http_dir"></a> [http\_dir](#input\_http\_dir) | Directory where the Cloud Init files (and ISO) are hosted. | `string` | `"http"` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | Amount of RAM allocated to the VM in megabytes. | `number` | `512` | no |
| <a name="input_password"></a> [password](#input\_password) | Password for the default VM user. | `string` | `"vagrant"` | no |
| <a name="input_source_iso"></a> [source\_iso](#input\_source\_iso) | URL of the Debian cloud image used as the build source. | `string` | `"https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-arm64.qcow2"` | no |
| <a name="input_username"></a> [username](#input\_username) | Default username created for the VM. | `string` | `"vagrant"` | no |
| <a name="input_vm_name"></a> [vm\_name](#input\_vm\_name) | Name of the virtual machine image to build. | `string` | `"debian"` | no |


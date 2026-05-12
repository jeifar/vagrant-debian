# Vagrant Debian

I really didn't like the way that some vagrantboxes are built and some others don't basically have any sort of resource whatsoever. I decided to build my own for Apple Silicon computers.

## Requirements

- MacOS (Apple Silicon)
- Binaries specified on the Makefile

## Usage

Just run the commands on the makefile

```shell
$ make
Builds a Debian 13 (Trixie) VagrantBox image from the latest cloud image available
The following commands are available:
 - mkiso        : Creates the cloud config ISO from the user-data and meta-data provided
 - build        : Builds the Debian VagrantBox image
 - clean        : Cleans all the outputs including the Cloud Config ISO and the VagrantBox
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


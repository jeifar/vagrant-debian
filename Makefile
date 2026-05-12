PACKER_BIN := packer
ISO_BIN := mkisofs
QEMU_BIN := qemu-system-aarch64

OS   := $(shell uname -s)
ARCH := $(shell uname -m)

SEED_ISO = seed.iso
HTTP_DIR := ./http
OUTPUT_FILE = debian-arm64.box

NULL_DEVICE := /dev/null 2>&1

.PHONY: all mkiso build clean

default:
	@echo "Builds a Debian 13 (Trixie) VagrantBox image from the latest cloud image available"
	@echo "The following commands are available:"
	@echo " - mkiso	: Creates the cloud config ISO from the user-data and meta-data provided"
	@echo " - build	: Builds the Debian VagrantBox image"
	@echo " - clean	: Cleans all the outputs including the Cloud Config ISO and the VagrantBox"

check-platform:
	@if [ "$(OS)" != "Darwin" ] || [ "$(ARCH)" != "arm64" ]; then \
		echo "This program is only meant to run on macOS arm64 (Apple Silicon)"; \
		echo "Skipping build."; \
		exit 0; \
	fi

check-mkiso-bin:
	@$(ISO_BIN) --version >$(NULL_DEVICE) || { echo "$(ISO_BIN) not found. Install it via 'brew install cdrtools'"; exit 1; }

check-binaries:
	@echo "Checking dependencies are installed.."
	@$(PACKER_BIN) --version >$(NULL_DEVICE) || { echo "$(PACKER_BIN) not found. Install it via brew install packer'"; exit 1; }
	@$(ISO_BIN) --version >$(NULL_DEVICE) || { echo "$(ISO_BIN) not found. Install it via 'brew install cdrtools'"; exit 1; }
	@$(QEMU_BIN) --version >$(NULL_DEVICE) || { echo "$(QEMU_BIN) not found. Install it via 'brew install qemu'"; exit 1; }
	@echo "All dependencies found!"

check: check-platform check-binaries
	@echo "Formatting HCL files.."
	@$(PACKER_BIN) fmt .

	@echo "Pulling the required modules.."
	@$(PACKER_BIN) init .

	@echo "All set!"

all: check mkiso build clean

mkiso: check-mkiso-bin
		$(ISO_BIN) -output $(HTTP_DIR)/$(SEED_ISO) -volid cidata -joliet -rock $(HTTP_DIR)/user-data $(HTTP_DIR)/meta-data

build: check mkiso
		$(PACKER_BIN) build .

clean:
	rm -rf $(HTTP_DIR)/$(SEED_ISO) $(OUTPUT_FILE)


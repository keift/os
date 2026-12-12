#!/usr/bin/env bash

set -euo pipefail

# File system

mkdir -p /boot/efi && cp -av /usr/lib/efi/*/*/EFI /boot/efi

# Softwares

## Packages

### System

dnf install -y \
  dracut-live \
  livesys-scripts

### Applications

dnf install -y \
  anaconda-live \
  anaconda-webui

dnf clean all

# Boot

kernel_version=$(kernel-install list --json pretty | jq -r ".[] | select(.has_kernel == true) | .version")
DRACUT_NO_XATTR=1

dracut -f \
  --no-hostonly \
  --reproducible \
  --kver "${kernel_version}" \
  --add "dmsquash-live dmsquash-live-autooverlay" \
  /usr/lib/modules/"${kernel_version}"/initramfs.img

# Backups

cp -rf /usr/share/anaconda /usr/share/anaconda.bak

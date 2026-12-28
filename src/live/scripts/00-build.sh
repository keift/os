#!/usr/bin/env bash

set -euo pipefail

# File system

mkdir -p /boot/efi

cp -av /usr/lib/efi/*/*/EFI /boot/efi

# Softwares

## Packages

### System

dnf install -y \
  dracut-live \
  livesys-scripts

### Applications

dnf install -y \
  anaconda-live

dnf clean all

# Backups

cp -rf /usr/share/anaconda /usr/share/anaconda.bak

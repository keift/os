#!/usr/bin/env bash

# File system

mkdir -p /boot/efi && cp -av /usr/lib/efi/*/*/EFI /boot/efi

# Softwares

## Packages

### System

dnf install -y \
  livesys-scripts

### Applications

dnf install -y \
  anaconda-live

dnf clean all

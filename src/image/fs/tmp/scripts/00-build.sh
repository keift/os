#!/usr/bin/env bash

set -euo pipefail

# File system

rm -rf /opt
ln -sf /var/opt /opt

rm -rf /usr/local
ln -sf /var/usrlocal /usr/local

# Softwares

## Repositories

dnf install -y \
  https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

## Packages

### System

dnf install -y \
  fedora-release-ostree-desktop

### Desktop

dnf install -y \
  gnome-shell \
  gnome-session \
  gdm \
  gnome-initial-setup \
  glibc-all-langpacks

### Boot

dnf install -y \
  plymouth \
  plymouth-system-theme

### Applications

dnf install -y \
  flatpak \
  gnome-software \
  nautilus \
  ptyxis

### Misc

dnf install -y \
  wget \
  bash-color-prompt

## Groups

### Desktop

dnf group install -y \
  fonts

### Drivers

dnf group install -y \
  hardware-support \
  input-methods \
  multimedia \
  guest-desktop-agents

## Removes

### Misc

dnf remove -y \
  console-login-helper-messages

dnf clean all

# Boot

kernel_version=$(kernel-install list --json pretty | jq -r ".[] | select(.has_kernel == true) | .version")
DRACUT_NO_XATTR=1

dracut -f \
  --no-hostonly \
  --reproducible \
  --kver "${kernel_version}" \
  /usr/lib/modules/"${kernel_version}"/initramfs.img

# Backups

cp -f /usr/lib/os-release /usr/lib/os-release.bak

cp -rf /usr/share/gnome-initial-setup /usr/share/gnome-initial-setup.bak
cp -rf /usr/share/icons /usr/share/icons.bak
cp -rf /usr/share/pixmaps /usr/share/pixmaps.bak
cp -rf /usr/share/plymouth /usr/share/plymouth.bak

#!/usr/bin/env bash

set -euo pipefail

# File changes

sed -i "s/^livesys_session=.*/livesys_session=\"gnome\"/" /etc/sysconfig/livesys

sed -i "/^favorite-apps=/d" /usr/libexec/livesys/sessions.d/livesys-gnome

echo "VARIANT_ID=\"silverblue\"" >> /usr/lib/os-release

# Systemd

systemctl mask maintenance
systemctl mask maintenance.timer

systemctl mask update
systemctl mask update.timer

systemctl mask brew-setup

systemctl mask brew-update
systemctl mask brew-update.timer

systemctl mask brew-upgrade
systemctl mask brew-upgrade.timer

systemctl enable var-tmp.mount

# Image

podman pull ghcr.io/keift/os:1

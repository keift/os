#!/usr/bin/env bash

set -euo pipefail

# File changes

echo "VARIANT_ID=\"silverblue\"" >> /usr/lib/os-release

sed -i "s/^NoDisplay=true/NoDisplay=false/" /usr/share/applications/liveinst.desktop
sed -i "/^\[Desktop Entry\]/a NoDisplay=true" /usr/share/applications/org.mozilla.firefox.desktop

# Systemd

systemctl mask keift-os-maintenance
systemctl mask keift-os-maintenance.timer

systemctl mask keift-os-update
systemctl mask keift-os-update.timer

systemctl mask brew-setup

systemctl mask brew-update
systemctl mask brew-update.timer

systemctl mask brew-upgrade
systemctl mask brew-upgrade.timer

systemctl enable var-tmp.mount

# Image

podman pull ghcr.io/keift/os

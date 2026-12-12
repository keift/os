#!/usr/bin/env bash

set -euo pipefail

# File changes

sed -i "s/^NoDisplay=true/NoDisplay=false/" /usr/share/applications/liveinst.desktop
sed -i "/^\[Desktop Entry\]/a NoDisplay=true" /usr/share/applications/org.mozilla.firefox.desktop

# Systemd

systemctl mask keift-os-maintenance
systemctl mask keift-os-maintenance.timer

systemctl mask keift-os-update
systemctl mask keift-os-update.timer

# Image

podman pull ghcr.io/keift/os

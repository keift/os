#!/usr/bin/env bash

set -euo pipefail

# File changes

sed -i "s|^PRETTY_NAME=.*|PRETTY_NAME=\"Keift OS 1 Mabolla\"|" /usr/lib/os-release
sed -i "s|^NAME=.*|NAME=\"Keift OS\"|" /usr/lib/os-release
sed -i "s|^VERSION=.*|VERSION=\"1 Mabolla\"|" /usr/lib/os-release

echo "VARIANT_ID=\"silverblue\"" >> /usr/lib/os-release

cp -f /usr/share/icons/Adwaita/scalable/places/user-home.svg /usr/share/icons/hicolor/scalable/apps/org.gnome.Nautilus.svg

find /usr/share/icons/hicolor -name "fedora-logo-icon.png" ! -path /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.png -exec cp -f /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.png {} \;
find /usr/share/icons/hicolor -name "fedora-logo-icon.svg" ! -path /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.svg -exec cp -f /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.svg {} \;

# Systemd

systemctl preset-all

systemctl mask bootc-fetch-apply-updates
systemctl mask bootc-fetch-apply-updates.timer

sed -i "/^\[Service\]/a SuccessExitStatus=1" /usr/lib/systemd/system/systemd-remount-fs.service

# Extensions

chmod +x /tmp/scripts/install_extension.sh

/tmp/scripts/install_extension.sh appindicatorsupport@rgcjonas.gmail.com
/tmp/scripts/install_extension.sh blur-my-shell@aunetx
/tmp/scripts/install_extension.sh clipboard-indicator@tudmotu.com
/tmp/scripts/install_extension.sh dash-to-dock@micxgx.gmail.com
/tmp/scripts/install_extension.sh ding@rastersoft.com
/tmp/scripts/install_extension.sh logomenu@aryan_k

# Misc

chmod +x /usr/bin/keift-os-maintenance.sh

gtk-update-icon-cache -f /usr/share/icons/Adwaita
gtk-update-icon-cache -f /usr/share/icons/hicolor
glib-compile-schemas /usr/share/glib-2.0/schemas
dconf update

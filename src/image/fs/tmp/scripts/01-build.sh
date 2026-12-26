#!/usr/bin/env bash

set -euo pipefail

# File changes

sed -i "s/^PRETTY_NAME=.*/PRETTY_NAME=\"Keift OS 1 Mabolla\"/" /usr/lib/os-release
sed -i "s/^NAME=.*/NAME=\"Keift OS\"/" /usr/lib/os-release
sed -i "s/^VERSION=.*/VERSION=\"1 Mabolla\"/" /usr/lib/os-release

cp -f /usr/share/icons/Adwaita/scalable/places/user-home.svg /usr/share/icons/hicolor/scalable/apps/org.gnome.Nautilus.svg

find /usr/share/icons/hicolor -name "fedora-logo-icon.png" ! -path /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.png -exec cp -f /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.png {} \;
find /usr/share/icons/hicolor -name "fedora-logo-icon.svg" ! -path /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.svg -exec cp -f /usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.svg {} \;

# Systemd

systemctl preset-all

sed -i "/^\[Service\]/a SuccessExitStatus=1" /usr/lib/systemd/system/systemd-remount-fs.service

# Extensions

bash /tmp/scripts/install_extension.sh appindicatorsupport@rgcjonas.gmail.com
bash /tmp/scripts/install_extension.sh blur-my-shell@aunetx
bash /tmp/scripts/install_extension.sh clipboard-indicator@tudmotu.com
bash /tmp/scripts/install_extension.sh dash-to-dock@micxgx.gmail.com
bash /tmp/scripts/install_extension.sh ding@rastersoft.com
bash /tmp/scripts/install_extension.sh logomenu@aryan_k

# Misc

chmod +x /usr/bin/maintenance.sh
chmod +x /usr/bin/update.sh

gtk-update-icon-cache -f /usr/share/icons/Adwaita
gtk-update-icon-cache -f /usr/share/icons/hicolor
glib-compile-schemas /usr/share/glib-2.0/schemas
dconf update

# Initramfs

kernel_version=$(kernel-install list --json pretty | jq -r ".[] | select(.has_kernel == true) | .version")

DRACUT_NO_XATTR=1 dracut -f \
  --no-hostonly \
  --reproducible \
  --kver "${kernel_version}" \
  /usr/lib/modules/"${kernel_version}"/initramfs.img

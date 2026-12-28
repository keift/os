#!/usr/bin/env bash

execute() {
  for bus_path in /run/user/*/bus; do
    if [ -e "${bus_path}" ]; then
      local uid=$(echo "${bus_path}" | cut -f 4 -d "/")

      if [ "${uid}" -ge 1000 ]; then
        local username=$(id -n -u "${uid}")

        sudo -u "${username}" DBUS_SESSION_BUS_ADDRESS="unix:path=${bus_path}" "${@}"
      fi
    fi
  done
}

if [ -w /usr ]; then
  live=true
else
  live=false
fi

while ! ls /home/*/.config/gnome-initial-setup-done &> /dev/null && [ "${live}" = false ]; do sleep 10; done

while ! curl -fsSL --max-time 10 https://flathub.org &> /dev/null; do sleep 10; done

sleep 10

systemctl preset fstrim &> /dev/null
systemctl preset fstrim.timer &> /dev/null

cp -f /usr/etc/dconf/db/distro.d/90-keift-os /etc/dconf/db/distro.d/90-keift-os &> /dev/null

mkdir -p /var/lib/keift-os &> /dev/null

target_sequence=0
current_sequence=$(cat /var/lib/keift-os/maintenance-sequence 2> /dev/null || echo "-1")

if [ "${current_sequence}" -lt "${target_sequence}" ]; then
  if [ "${current_sequence}" = "-1" ]; then
    if echo "${LANG}" | grep -q "TR"; then
      [ "${live}" = false ] && execute notify-send -a "Keift OS" "Kurulum devam ediyor..." "Kurulumun tamamlanması birkaç dakika sürebilir." &> /dev/null
    else
      [ "${live}" = false ] && execute notify-send -a "Keift OS" "Installation is in progress..." "The installation may take a few minutes to complete." &> /dev/null
    fi
  else
    if echo "${LANG}" | grep -q "TR"; then
      [ "${live}" = false ] && execute notify-send -a "Keift OS" "Güncelleme devam ediyor..." "Güncellemenin tamamlanması birkaç dakika sürebilir." &> /dev/null
    else
      [ "${live}" = false ] && execute notify-send -a "Keift OS" "Update is in progress..." "The update may take a few minutes to complete." &> /dev/null
    fi
  fi

  success=true

  for ((sequence = current_sequence + 1; sequence <= target_sequence; sequence++)); do
    if [ "${sequence}" -eq 0 ]; then
      for remote in $(flatpak remotes --system --show-disabled --columns name); do
        flatpak remote-delete --force --system "${remote}" &> /dev/null
      done

      for remote in $(flatpak remotes --user --show-disabled --columns name); do
        flatpak remote-delete --force --user "${remote}" &> /dev/null
      done

      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo &> /dev/null || success=false

      if [ "${live}" = false ]; then
        flatpak install -y flathub net.nokyan.Resources &> /dev/null || success=false # Resources
        flatpak install -y flathub org.gnome.Calculator &> /dev/null || success=false # Calculator
        flatpak install -y flathub org.gnome.Calendar &> /dev/null || success=false   # Calendar
        flatpak install -y flathub org.gnome.clocks &> /dev/null || success=false     # Clocks
        flatpak install -y flathub org.gnome.Contacts &> /dev/null || success=false   # Contacts
        flatpak install -y flathub org.gnome.Decibels &> /dev/null || success=false   # Audio Player
        flatpak install -y flathub org.gnome.Epiphany &> /dev/null || success=false   # Web
        flatpak install -y flathub org.gnome.Loupe &> /dev/null || success=false      # Image Viewer
        flatpak install -y flathub org.gnome.Maps &> /dev/null || success=false       # Maps
        flatpak install -y flathub org.gnome.Papers &> /dev/null || success=false     # Document Viewer
        flatpak install -y flathub org.gnome.Showtime &> /dev/null || success=false   # Video Player
        flatpak install -y flathub org.gnome.Snapshot &> /dev/null || success=false   # Camera
        flatpak install -y flathub org.gnome.TextEditor &> /dev/null || success=false # Text Editor
        flatpak install -y flathub org.gnome.Weather &> /dev/null || success=false    # Weather
      fi

      execute gsettings reset org.gnome.shell app-picker-layout &> /dev/null
      execute gsettings reset org.gnome.shell favorite-apps &> /dev/null
    fi

    [ "${success}" = false ] && break

    echo "${sequence}" > /var/lib/keift-os/maintenance-sequence 2> /dev/null
  done

  if [ "${current_sequence}" = "-1" ]; then
    if echo "${LANG}" | grep -q "TR"; then
      [ "${success}" = true ] && [ "${live}" = false ] && execute notify-send -a "Keift OS" "Kurulum tamamlandı" "Keift OS'iniz hazır." &> /dev/null
    else
      [ "${success}" = true ] && [ "${live}" = false ] && execute notify-send -a "Keift OS" "Installation complete" "Your Keift OS is ready." &> /dev/null
    fi
  else
    if echo "${LANG}" | grep -q "TR"; then
      [ "${success}" = true ] && [ "${live}" = false ] && execute notify-send -a "Keift OS" "Güncelleme tamamlandı" "Keift OS'iniz hazır." &> /dev/null
    else
      [ "${success}" = true ] && [ "${live}" = false ] && execute notify-send -a "Keift OS" "Update complete" "Your Keift OS is ready." &> /dev/null
    fi
  fi
fi

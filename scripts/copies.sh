#!/usr/bin/env bash

mkdir -p ./src/image/fs/usr/share/icons/hicolor/scalable/apps

cp -f ./assets/icon-black-suitable.png ./src/image/fs/usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.png
cp -f ./assets/icon-black.svg ./src/image/fs/usr/share/icons/hicolor/scalable/apps/fedora-logo-icon.svg
cp -f ./assets/icon-black.svg ./src/image/fs/usr/share/icons/hicolor/scalable/apps/start-here.svg

mkdir -p ./src/image/fs/usr/share/keift-os/logo-menu

cp -f ./assets/icon-white-submark.png ./src/image/fs/usr/share/keift-os/logo-menu/icon.png

mkdir -p ./src/image/fs/usr/share/pixmaps

cp -f ./assets/icon-black.ico ./src/image/fs/usr/share/pixmaps/fedora-logo.ico
cp -f ./assets/icon-black.png ./src/image/fs/usr/share/pixmaps/fedora-logo-sprite.png
cp -f ./assets/icon-black.svg ./src/image/fs/usr/share/pixmaps/fedora-logo-sprite.svg
cp -f ./assets/icon-white.png ./src/image/fs/usr/share/pixmaps/system-logo-white.png
cp -f ./assets/logo-black-small-x2.png ./src/image/fs/usr/share/pixmaps/fedora_logo_med.png
cp -f ./assets/logo-black-small-x2.png ./src/image/fs/usr/share/pixmaps/fedora-logo-small.png
cp -f ./assets/logo-black-small.png ./src/image/fs/usr/share/pixmaps/fedora-logo.png
cp -f ./assets/logo-white-small-x2.png ./src/image/fs/usr/share/pixmaps/fedora_whitelogo_med.png
cp -f ./assets/logo-white-small-x2.png ./src/image/fs/usr/share/pixmaps/fedora-gdm-logo.png
cp -f ./assets/logo-white.svg ./src/image/fs/usr/share/pixmaps/fedora_whitelogo.svg

mkdir -p ./src/image/fs/usr/share/plymouth/themes/spinner

cp -f ./assets/logo-white-small-x2.png ./src/image/fs/usr/share/plymouth/themes/spinner/watermark.png

mkdir -p ./src/image/fs/usr/share/licenses/keift-os

cp -f ./LICENSE.md ./src/image/fs/usr/share/licenses/keift-os/LICENSE.md
cp -f ./ATTRIBUTIONS.md ./src/image/fs/usr/share/licenses/keift-os/ATTRIBUTIONS.md

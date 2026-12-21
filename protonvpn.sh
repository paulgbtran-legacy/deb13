#!/bin/bash

# Install ProtonVPN
wget https://repo.protonvpn.com/debian/dists/stable/main/binary-all/protonvpn-stable-release_1.0.10_all.deb
echo "c8a9fffb4ebdd63db08ce7f11c9b0ac394064ae6a210feb9ab63a0f7d8d060a7 protonvpn-stable-release_1.0.10_all.deb" | sha256sum --check -
sudo dpkg -i ./protonvpn-stable-release_1.0.10_all.deb && sudo apt update
sudo apt install proton-vpn-gnome-desktop
# sudo apt install gnome-shell-extension-appindicator gnome-shell-extension-prefs
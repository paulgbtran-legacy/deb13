#!/bin/bash

sudo dpkg --add-architecture i386
sudo apt update

# Wine
sudo apt install wine wine32 wine64 libwine libwine:i386 fonts-wine winetricks
wine --version
winecfg
# Steam
sudo apt install mesa-vulkan-drivers mesa-vulkan-drivers:i386 libgl1-mesa-dri:i386 steam-installer
# Lutris
echo -e "Types: deb\nURIs: https://opensuse.org: ./\nComponents: \nSigned-By: /etc/apt/keyrings/lutris.gpg" | sudo tee /etc/apt/sources.list.d/lutris.sources > /dev/null
wget -q -O- https://download.opensuse.org/repositories/home:/strycore:/lutris/Debian_13/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/lutris.gpg
sudo apt update
sudo apt install lutris
# Heroic Games Launcher + Proton Plus
flatpak install flathub com.heroicgameslauncher.hgl com.vysp3r.ProtonPlus

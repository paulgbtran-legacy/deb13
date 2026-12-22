#!/bin/bash

sudo dpkg --add-architecture i386
sudo apt update

# Wine
sudo apt install wine wine32 wine64 libwine libwine:i386 fonts-wine
wine --version
sudo winecfg
# Steam
# add contrib to /etc/apt/sources.list before running this command
sudo apt install mesa-vulkan-drivers mesa-vulkan-drivers:i386 libgl1-mesa-dri:i386 steam-installer
# Lutris
sudo apt update
sudo apt install lutris
# Heroic Games Launcher + Proton Plus
flatpak install flathub com.heroicgameslauncher.hgl com.vysp3r.ProtonPlus

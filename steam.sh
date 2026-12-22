#!/bin/bash

# Install Steam (amd64)
sudo apt purge xserver-xorg-video-intel && sudo apt autoremove && sudo apt clean
sudo dpkg --add-architecture i386
sudo apt update && sudo apt install steam-installer
sudo apt install mesa-vulkan-drivers libglx-mesa0:i386 mesa-vulkan-drivers:i386 libgl1-mesa-dri:i386


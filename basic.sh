#!/bin/bash
# BASIC APP INSTALL

# Perform updates before setting up new packages.
sudo cp sources.list /etc/apt/
sudo chmod 644 /etc/apt/sources.list
sudo apt update && sudo apt upgrade

# Remove Debian's preinstalled bloatware
sudo apt purge $(cat bloat.list)
sudo apt autoremove
sudo apt clean

# Install packages from Debian repositories
sudo apt install $(cat packages.list)

# Install fonts to system
sudo cp ./fonts/* /usr/share/fonts/
echo "Fonts installed to /usr/share/fonts/"

sudo dpkg-reconfigure console-setup

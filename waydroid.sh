#!/bin/bash
if echo $XDG_SESSION_TYPE = wayland; then
    sudo apt update
    sudo apt install waydroid -y
    sudo ufw allow 53
    sudo ufw allow 67
    sudo ufw default allow FORWARD
    sudo systemctl enable --now waydroid-container
    sudo waydroid init -fs GAPPS
fi
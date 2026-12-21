#!/bin/bash

sudo apt update
sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager

sudo systemctl enable --now libvirtd
sudo usermod -aG libvirt,kvm "$USER"

virsh net-list --all
sudo virsh net-start default
sudo virsh net-autostart default

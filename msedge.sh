#!/bin/bash

# Install Microsoft Edge
wget https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_149.0.4022.80-1_amd64.deb
sudo cp microsoft-edge.sources /etc/apt/sources.list.d/
sudo apt install microsoft-edge-stable_149.0.4022.80-1_amd64.deb

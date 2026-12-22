#!/bin/bash

# Install VSCode
sudo apt install wget gpg &&
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor -o /usr/share/keyrings/microsoft.gpg
sudo cp vscode.sources /etc/apt/sources.list.d/
sudo apt update &&
sudo apt install code # or code-insiders
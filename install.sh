#!/bin/bash
# Installation Script for Technitium DNS Server on Raspberry Pi Zero 2 W
# This script should be copied to your Raspberry Pi and executed there.

echo "Updating system..."
sudo apt update && sudo apt upgrade -y

echo "Downloading and running Technitium installer..."
curl -sSL https://download.technitium.com/dns/install.sh | sudo bash

echo ""
echo "Installation complete!"
echo "Access the web console at: http://<your-pi-ip-address>:5380"
echo "Default Username: admin"
echo "Default Password: admin"
echo ""
echo "Note: The Pi Zero 2 W has 512MB RAM. To keep performance optimal, please"
echo "avoid using overly large blocklists (keep them under ~500k entries)."

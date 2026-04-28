# Technitium DNS Server Setup for Raspberry Pi Zero 2 W

This folder contains scripts and notes for setting up Technitium DNS Server as an alternative to Pi-hole on a Raspberry Pi Zero 2 W.

## Why Technitium instead of Pi-hole?
Technitium is a powerful, cross-platform DNS server that includes a built-in ad blocker. It uses a modern web interface and provides detailed analytics.

## Prerequisites
1. **Raspberry Pi OS**: Flash a standard 64-bit Raspberry Pi OS (Lite is recommended to save RAM) to your SD card. 
   *(Note: Pi Zero 2 W supports 64-bit ARMv8, unlike the older Pi Zeros).*
2. **Network**: Connect your Pi to your Wi-Fi network and ensure you can SSH into it.
3. **Static IP**: Ensure your Pi has a static IP address on your network (configured via your router).

## Installation

### Option 1: Run the script directly (Recommended)
You can directly run the official one-liner on your Pi without needing to transfer any files. SSH into your Pi and run:

```bash
curl -sSL https://download.technitium.com/dns/install.sh | sudo bash
```

### Option 2: Copying the install script
If you want to use the script stored in this repository:
1. Copy `install.sh` to your Pi via SCP or SFTP.
2. Make it executable: `chmod +x install.sh`
3. Run it: `./install.sh`

## Post-Installation
1. Open a browser and go to `http://<your-pi-ip-address>:5380`
2. Login with the default credentials:
   - **Username**: `admin`
   - **Password**: `admin`
3. Change your password immediately.
4. Point your router's primary DNS server to your Pi's static IP address to start blocking ads network-wide!

## Performance Warning
The Raspberry Pi Zero 2 W has **512MB of RAM**. Technitium stores blocklists in memory. To avoid system instability or out-of-memory errors, keep your blocklists moderate (under 500k-1M entries).

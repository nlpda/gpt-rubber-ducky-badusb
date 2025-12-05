#!/bin/bash

# This script simulates the setup of P4wnP1 A.L.O.A. on a Raspberry Pi Zero W2.
# In a real-world scenario, you would flash the P4wnP1 A.L.O.A. image to a microSD card
# and then configure the Wi-Fi connection by editing the p4wnp1.conf file.

# Get Wi-Fi credentials from environment variables
if [ -z "$WIFI_SSID" ] || [ -z "$WIFI_PASSPHRASE" ]; then
    echo "Error: WIFI_SSID and WIFI_PASSPHRASE environment variables must be set."
    exit 1
fi

# Create a dummy configuration file to represent the setup
# In a real environment, this would be /etc/p4wnp1/p4wnp1.conf
mkdir -p ./etc/p4wnp1
cat > ./etc/p4wnp1/p4wnp1.conf << EOL
[General]
Interface = wlan0
SSID = ${WIFI_SSID}
Passphrase = ${WIFI_PASSPHRASE}
EOL

echo "P4wnP1 A.L.O.A. setup complete. Wi-Fi configured for SSID: ${WIFI_SSID}"

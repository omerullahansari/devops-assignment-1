#!/bin/bash
HOSTNAME_VALUE=$(hostname)
TODAY=$(date +%F)
CURRENT_USER=$(whoami)
echo "Hostname: $HOSTNAME_VALUE"
echo "Date: $TODAY"
echo "Current user: $CURRENT_USER"
echo "Disk usage for /:"
df -h /

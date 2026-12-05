#!/bin/bash

HOSTNAME_VALUE=$(hostname)
TODAY=$(date +%Y-%m-%d)
CURRENT_USER=$(whoami)

echo "System Report"
echo "Hostname: $HOSTNAME_VALUE"
echo "Date: $TODAY"
echo "Current User: $CURRENT_USER"
echo "Disk Usage:"
df -h /

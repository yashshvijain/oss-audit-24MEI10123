#!/bin/bash

echo "===== System Identity Report ====="

echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Current Directory: $(pwd)"
echo "Date: $(date)"
echo "Uptime:"
uptime

echo "Kernel Version:"
uname -r

echo "Operating System:"
cat /etc/os-release


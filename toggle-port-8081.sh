#!/bin/bash

PORT=8081

# Ensure script is run as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root:"
    echo "sudo $0"
    exit 1
fi

# Check if UFW exists
if ! command -v ufw >/dev/null 2>&1; then
    echo "UFW is not installed."
    exit 1
fi

# Check if UFW is active
STATUS=$(ufw status | head -n1)

if [[ "$STATUS" != *"Status: active"* ]]; then
    echo "UFW is installed but not active."
    echo "Enable it first with:"
    echo "sudo ufw enable"
    exit 1
fi

# Determine if port is already allowed
if ufw status | grep -qE "^${PORT}(/tcp)?\s+ALLOW"; then
    echo "Port $PORT is currently OPEN."
    echo "Closing port..."

    ufw delete allow ${PORT}/tcp

    echo "Port $PORT has been CLOSED."
else
    echo "Port $PORT is currently CLOSED."
    echo "Opening port..."

    ufw allow ${PORT}/tcp

    echo "Port $PORT has been OPENED."
fi

echo
echo "Current firewall rule:"
ufw status numbered | grep "$PORT"
#!/bin/bash

# Bandwidth Test Server - Test File Generator
# Created by Carmine Bufano

set -e

WEB_ROOT="/var/www/html"
SIZE_MB=${1:-100}

echo "Generating ${SIZE_MB} MB test file..."

if [ "$EUID" -ne 0 ]; then
    echo "Error: Please run as root (sudo)"
    exit 1
fi

dd if=/dev/urandom of="$WEB_ROOT/testfile-${SIZE_MB}mb.bin" bs=1M count="$SIZE_MB" status=progress

chmod 644 "$WEB_ROOT/testfile-${SIZE_MB}mb.bin"

echo
echo "Created: $WEB_ROOT/testfile-${SIZE_MB}mb.bin"
echo "Size: ${SIZE_MB} MB"

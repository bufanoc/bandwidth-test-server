#!/bin/bash

# Bandwidth Test Server - Deployment Script
# Created by Carmine Bufano

set -e

WEB_ROOT="/var/www/html"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "==================================="
echo "Bandwidth Test Server - Deployment"
echo "==================================="
echo

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Error: Please run as root (sudo)"
    exit 1
fi

# Check if Apache is installed
if ! command -v apache2 &> /dev/null && ! command -v httpd &> /dev/null; then
    echo "Error: Apache is not installed"
    echo "Install with: apt install apache2 (Debian/Ubuntu)"
    echo "         or: dnf install httpd (RHEL/Fedora)"
    exit 1
fi

echo "[1/4] Creating web root directory..."
mkdir -p "$WEB_ROOT"

echo "[2/4] Copying application files..."
cp "$PROJECT_ROOT/src/index.html" "$WEB_ROOT/"

echo "[3/4] Generating 100 MB test file..."
dd if=/dev/urandom of="$WEB_ROOT/testfile-100mb.bin" bs=1M count=100 status=progress

echo "[4/4] Setting permissions..."
chmod 644 "$WEB_ROOT/index.html"
chmod 644 "$WEB_ROOT/testfile-100mb.bin"

echo
echo "==================================="
echo "Deployment complete!"
echo "==================================="
echo
echo "Files deployed to: $WEB_ROOT"
echo "  - index.html"
echo "  - testfile-100mb.bin (100 MB)"
echo
echo "Access your server at: http://$(hostname -I | awk '{print $1}')/"
echo

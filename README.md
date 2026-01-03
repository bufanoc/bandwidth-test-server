# Bandwidth Test Server

A modern, single-page web application for testing server bandwidth with a beautiful UI.

## Features

- Clean, modern UI with animated background
- 100 MB downloadable test file for bandwidth measurement
- In-browser speed test with real-time progress
- Responsive design
- No external dependencies

## Project Structure

```
bandwidth-test-server/
├── README.md
├── src/
│   └── index.html
└── scripts/
    ├── deploy.sh
    └── generate-testfile.sh
```

## Requirements

- Apache2 (or any web server)
- Linux/Unix environment

## Installation

### 1. Install Apache (if not already installed)

**Debian/Ubuntu:**
```bash
sudo apt update
sudo apt install apache2
sudo systemctl enable apache2
sudo systemctl start apache2
```

**RHEL/CentOS/Fedora:**
```bash
sudo dnf install httpd
sudo systemctl enable httpd
sudo systemctl start httpd
```

### 2. Deploy the Application

Run the deployment script:
```bash
chmod +x scripts/deploy.sh
sudo ./scripts/deploy.sh
```

Or deploy manually:
```bash
# Copy the HTML file
sudo cp src/index.html /var/www/html/

# Generate the test file (100 MB)
sudo dd if=/dev/urandom of=/var/www/html/testfile-100mb.bin bs=1M count=100

# Set permissions
sudo chmod 644 /var/www/html/index.html
sudo chmod 644 /var/www/html/testfile-100mb.bin
```

### 3. Verify Installation

```bash
# Check Apache status
sudo systemctl status apache2

# Test local access
curl -I http://localhost/
```

## Usage

1. Navigate to your server's IP address or domain in a web browser
2. Click "Download 100 MB Test File" for a direct download test
3. Click "Start Speed Test" for an in-browser bandwidth measurement

## Configuration

### Changing Test File Size

Edit `scripts/generate-testfile.sh` and modify the `count` parameter:
- `count=100` = 100 MB
- `count=500` = 500 MB
- `count=1000` = 1 GB

### Custom Web Root

If your web root is different from `/var/www/html/`, update the `WEB_ROOT` variable in the deployment scripts.

## Troubleshooting

### Permission Denied
```bash
sudo chown -R www-data:www-data /var/www/html/
sudo chmod 755 /var/www/html/
```

### Apache Not Starting
```bash
sudo apachectl configtest
sudo journalctl -xeu apache2
```

### Firewall Issues
```bash
# Allow HTTP traffic
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
```

## License

MIT License

## Author

Created by Carmine Bufano

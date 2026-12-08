
#!/bin/bash

set -e

echo "=============================="
echo "Starting Website Deployment"
echo "=============================="

PROJECT_DIR="$HOME/aws-devops-project/website"
WEB_DIR="/var/www/html"

echo "Copying website files..."

sudo cp "$PROJECT_DIR/index.html" "$WEB_DIR/"
sudo cp "$PROJECT_DIR/home.css" "$WEB_DIR/"

echo "Setting permissions..."

sudo chmod 644 "$WEB_DIR/index.html"
sudo chmod 644 "$WEB_DIR/home.css"

echo "Starting Apache..."

sudo systemctl enable --now httpd
sudo systemctl reload httpd

echo "Testing website..."

curl -f -s http://localhost >/dev/null

echo "Deployment Successful!"

#!/bin/bash

echo "=== Installing Apache Web Server ==="
sudo dnf install -y httpd

echo "=== Enabling and Starting Apache ==="
sudo systemctl enable --now httpd

echo "=== Configuring Firewall ==="
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload

echo "=== Apache Status ==="
systemctl status httpd --no-pager

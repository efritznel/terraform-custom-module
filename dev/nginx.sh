#!/bin/bash
set -e

sudo dnf update -y

# Install nginx
sudo dnf install -y nginx

# Enable at boot and start now
sudo systemctl enable nginx
sudo systemctl start nginx

# Verify
sudo systemctl status nginx --no-pager

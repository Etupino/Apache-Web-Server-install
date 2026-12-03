#!/bin/bash

LOG_FILE="/var/log/apache_install.log"

echo"Installing Apache Web Server and its dependencies"
sudo pacman -Sy --noconfirm apache $>> "$LOG_FILE"

sudo systemctl enable httpd &>> "$LOG_FILE"
sudo systemctl start httpd &>> "$LOG_FILE"

echo "Apache Web Server installation completed" >> "$LOG_FILE"

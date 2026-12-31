#!/bin/bash
# Automated LEMP Stack Setup Script for Amazon Linux 2023

set -e

echo "Updating system packages..."
dnf update -y

echo "Installing Nginx, MariaDB, PHP 8.6, and PHP MySQL driver..."
dnf install -y nginx mariadb105-server php8.6 php8.6-fpm php8.6-mysqlnd

echo "Enabling and starting services..."
systemctl enable --now nginx php-fpm mariadb

echo "LEMP stack installation complete!"
systemctl status nginx php-fpm mariadb --no-pager

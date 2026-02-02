#!/bin/bash
set -e

apt update
apt install -y apache2

systemctl enable apache2
systemctl start apache2

echo "<h1>Apache is working via GitHub CI/CD!</h1>" > /var/www/html/index.html

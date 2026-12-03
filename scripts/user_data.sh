#!/bin/bash
# EC2 User Data: runs once at first boot (Amazon Linux 2023)
set -e
dnf update -y
dnf install -y httpd amazon-cloudwatch-agent
systemctl enable --now httpd

cat > /var/www/html/index.html << 'HTML'
<!DOCTYPE html>
<html><head><title>Support Demo App</title></head>
<body style="font-family:Arial;margin:40px">
<h1>Support Demo Application</h1>
<p>Status: RUNNING on AWS EC2 with Apache.</p>
</body></html>
HTML

mkdir -p /opt/support-scripts /var/log/support

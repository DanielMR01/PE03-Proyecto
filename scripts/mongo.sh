#!/bin/bash
apt-get update
apt-get install -y mongodb
sed -i 's/bind_ip = 127.0.0.1/bind_ip = 0.0.0.0/' /etc/mongodb.conf
systemctl restart mongodb
#!/bin/bash
apt-get update
apt-get install -y nginx
# Configuración básica para servir archivos estáticos
systemctl start 


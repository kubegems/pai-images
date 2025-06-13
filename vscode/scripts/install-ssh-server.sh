#!/bin/bash

apt update && apt install -y openssh-server python3-pip
pip install tabulate

# 创建 sshd 运行目录
mkdir -p /var/run/sshd

sed -i 's/PasswordAuthentication.*/PasswordAuthentication no/g' /etc/ssh/sshd_config

echo "export VISIBLE=now" >> /etc/profile
rm -rf /etc/update-motd.d/00-header \
       /etc/update-motd.d/10-help-text \
       /etc/update-motd.d/50-motd-news \
       /etc/update-motd.d/60-unminimize \
       /etc/legal
chmod +x /etc/update-motd.d/99-banner

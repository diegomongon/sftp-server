#!/bin/bash
# Garante que diretório runtime do ssh exista
mkdir -p /var/run/sshd

# Inicia o SSH em foreground
/usr/sbin/sshd -D

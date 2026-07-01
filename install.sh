#!/bin/bash

# 1. Crear la carpeta SSH con los permisos correctos
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# 2. Inyectar la clave privada desde el secreto global (si existe)
if [ ! -z "$CPANEL_SSH_KEY" ]; then
    echo "$CPANEL_SSH_KEY" > ~/.ssh/id_rsa
    chmod 600 ~/.ssh/id_rsa
fi

# 3. Copiar la configuración del Host
# Usamos el directorio donde se clonó el repo de dotfiles
cp ssh_config ~/.ssh/config
chmod 600 ~/.ssh/config

echo "¡Configuración SSH para cPanel instalada con éxito!"
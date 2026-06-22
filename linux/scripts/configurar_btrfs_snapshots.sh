#!/bin/bash

# ==============================================================================
# SCRIPT DE CONFIGURACIÓN DE SNAPSHOTS BTRFS + GRUB (HIDPI) PARA ASAHI LINUX
# Diseñado para Arch Linux ARM (Apple Silicon M1 Pro)
# ==============================================================================

# Detener el script si ocurre algún error
set -e

echo "=== [1/7] Instalando paquetes necesarios ==="
sudo pacman -S --needed --noconfirm snapper grub-btrfs python-btrfs

echo "=== [2/7] Creando subvolúmenes de exclusión para datos efímeros ==="
# Aislamos cachés, logs y temporales para que no engorden las snapshots
for dir in /var/cache /var/log /var/tmp; do
    if [ -d "$dir" ] && [ ! -d "$dir/.roothash" ]; then
        echo "Aislando $dir..."
        sudo mv "$dir" "${dir}_backup"
        sudo btrfs subvolume create "$dir"
        sudo cp -aR "${dir}_backup/." "$dir/"
        sudo rm -rf "${dir}_backup"
    fi
done

echo "=== [3/7] Inicializando configuración de Snapper ==="
# Eliminamos cualquier rastro previo para evitar el error de conflicto
sudo rm -f /etc/snapper/configs/root

# Dejamos que Snapper cree la configuración y el subvolumen .snapshots a la vez
sudo snapper -c root create-config /

echo "=== [4/7] Optimizando archivo de configuración de Snapper ==="
# Configuramos permisos para el grupo wheel y reducimos los límites de retención
CONFIG_FILE="/etc/snapper/configs/root"
sudo sed -i 's/ALLOW_GROUPS=""/ALLOW_GROUPS="wheel"/' "$CONFIG_FILE"
sudo sed -i 's/TIMELINE_LIMIT_HOURLY=".*"/TIMELINE_LIMIT_HOURLY="5"/' "$CONFIG_FILE"
sudo sed -i 's/TIMELINE_LIMIT_DAILY=".*"/TIMELINE_LIMIT_DAILY="5"/' "$CONFIG_FILE"
sudo sed -i 's/TIMELINE_LIMIT_WEEKLY=".*"/TIMELINE_LIMIT_WEEKLY="0"/' "$CONFIG_FILE"
sudo sed -i 's/TIMELINE_LIMIT_MONTHLY=".*"/TIMELINE_LIMIT_MONTHLY="0"/' "$CONFIG_FILE"
sudo sed -i 's/TIMELINE_LIMIT_YEARLY=".*"/TIMELINE_LIMIT_YEARLY="0"/' "$CONFIG_FILE"

echo "=== [5/7] Activando automatización y demonios del sistema ==="
sudo systemctl enable --now snapper-timeline.timer
sudo systemctl enable --now snapper-cleanup.timer
sudo systemctl enable --now grub-btrfsd.service

echo "=== [6/7] Instalando y configurando snapper-rollback desde AUR ==="
# Se asume que usas 'yay' como asistente de AUR
if command -v yay &> /dev/null; then
    yay -S --needed --noconfirm snapper-rollback
    
    # Corregimos la ruta por defecto (@snapshots -> .snapshots) para que coincida con Snapper
    ROLLBACK_CONF="/etc/snapper-rollback.conf"
    if [ -f "$ROLLBACK_CONF" ]; then
        sudo sed -i 's/subvol_snapshots = @snapshots/subvol_snapshots = .snapshots/' "$ROLLBACK_CONF"
        echo "Configuración de snapper-rollback corregida exitosamente."
    fi
else
    echo "⚠️ ADVERTENCIA: 'yay' no está instalado. Instala 'snapper-rollback' manualmente"
    echo "y asegúrate de cambiar 'subvol_snapshots = @snapshots' por '.snapshots' en /etc/snapper-rollback.conf"
fi

echo "=== [7/7] Actualizando GRUB y creando snapshot inicial ==="
# Regeneramos el menú de GRUB para indexar los cambios
sudo grub-mkconfig -o /boot/grub/grub.cfg

# Creamos la primera captura de prueba con la sintaxis corregida
sudo snapper -c root create --type single --description "Instalación limpia y configuración base"

echo "=============================================================================="
echo " ¡PROCESO COMPLETADO CON ÉXITO!"
echo " Tu M1 Pro ya cuenta con un sistema indestructible de recuperación en GRUB."
echo "=============================================================================="


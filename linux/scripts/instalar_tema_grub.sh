#!/bin/bash

# ==============================================================================
# SCRIPT DE INSTALACIÓN AUTOMÁTICA DEL TEMA GRUB HIDPI PARA MACBOOK PRO M1 PRO
# Configuración: Elegant-forest-window-right-dark (Escalado 4K)
# ==============================================================================

# Detener el script si ocurre algún error
set -e

echo "=== [1/4] Clonando el repositorio de temas Elegant ==="
# Limpiamos cualquier clonación previa para evitar conflictos de carpetas
rm -rf Elegant-grub2-themes
git clone https://github.com
cd Elegant-grub2-themes

echo "=== [2/4] Ejecutando el instalador con tus parámetros exactos ==="
# -b: Instala directamente en /boot
# -t forest -p window -i right -c dark: Tu combinación visual favorita
# -s 4k: Fuerza los activos en alta resolución para la pantalla Retina
sudo ./install.sh -b -t forest -p window -i right -c dark -s 4k

echo "=== [3/4] Optimizando la resolución para la pantalla del M1 Pro ==="
GRUB_DEFAULT="/etc/default/grub"

# Reemplazamos o añadimos las líneas de resolución nativa escalada para evitar letras diminutas
sudo sed -i 's/^#*GRUB_GFXMODE=.*/GRUB_GFXMODE="2560x1600"/' "$GRUB_DEFAULT"

# Añadimos el payload para mantener la resolución en la carga de Linux si no existe
if ! grep -q "GRUB_GFXPAYLOAD_LINUX" "$GRUB_DEFAULT"; then
    echo 'GRUB_GFXPAYLOAD_LINUX="keep"' | sudo tee -a "$GRUB_DEFAULT" > /dev/null
else
    sudo sed -i 's/^#*GRUB_GFXPAYLOAD_LINUX=.*/GRUB_GFXPAYLOAD_LINUX="keep"/' "$GRUB_DEFAULT"
fi

echo "=== [4/4] Actualizando el cargador de arranque GRUB ==="
sudo grub-mkconfig -o /boot/grub/grub.cfg

echo "=============================================================================="
echo " ¡TEMA INSTALADO Y CONFIGURADO!"
echo " Al reiniciar verás tu menú del bosque flotando a la derecha en alta definición."
echo "=============================================================================="


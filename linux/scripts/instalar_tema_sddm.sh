#!/usr/bin/env bash

# -------------------------------------------------------------------------
# Script de Automatización para SDDM (Sugar-Candy) en Arch Linux ARM (Asahi)
# -------------------------------------------------------------------------

# Colores para la terminal
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # Sin color

echo -e "${BLUE}=== Iniciando configuración automatizada de SDDM ===${NC}"

# 1. Comprobar si se ejecuta como root (necesario para modificar /etc y usar pacman)
if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}[Error] Por favor, ejecuta este script usando sudo:${NC}"
  echo -e "${YELLOW}sudo $0${NC}"
  exit 1
fi

# 2. Instalar dependencias necesarias para el tema (Capa gráfica de Qt)
echo -e "\n${BLUE}[1/4] Instalando dependencias Qt necesarias...${NC}"
pacman -S --needed --noconfirm qt5-graphicaleffects qt5-quickcontrols2 qt5-svg

# 3. Descargar e instalar el tema Sugar-Candy manualmente
# (Se hace vía carpetas para asegurar el nombre exacto 'Sugar-Candy' sin depender de AUR)
THEME_DIR="/usr/share/sddm/themes/Sugar-Candy"

echo -e "\n${BLUE}[2/4] Instalando el tema Sugar-Candy en el sistema...${NC}"
if [ -d "$THEME_DIR" ]; then
    echo -e "${YELLOW}El directorio del tema ya existe. Reinstalándolo para asegurar integridad...${NC}"
    rm -rf "$THEME_DIR"
fi

# Clonamos temporalmente el repositorio oficial del tema
TMP_DIR=$(mktemp -d)
git clone https://github.com/MarianArlt/sddm-sugar-candy.git "$TMP_DIR"

# Creamos el directorio destino y movemos los archivos
mkdir -p "$THEME_DIR"
cp -r "$TMP_DIR"/* "$THEME_DIR/"
rm -rf "$TMP_DIR"

echo -e "${GREEN}✔ Tema instalado correctamente en: $THEME_DIR${NC}"

# 4. Determinar dónde aplicar la configuración del tema
echo -e "\n${BLUE}[3/4] Configurando SDDM para usar Sugar-Candy...${NC}"

# Buscamos si existe algún archivo de configuración prioritario en sddm.conf.d
CONFIG_FILE=""
CONF_D_FILES=$(ls /etc/sddm.conf.d/*.conf 2>/dev/null)

if [ -n "$CONF_D_FILES" ]; then
    # Si hay archivos en conf.d, elegimos el primero que encuentre ya que tiene prioridad
    CONFIG_FILE=$(echo "$CONF_D_FILES" | head -n 1)
    echo -e "${YELLOW}Detectado archivo de configuración prioritario en: $CONFIG_FILE${NC}"
else
    # Si no hay nada en conf.d, usamos el archivo principal
    CONFIG_FILE="/etc/sddm.conf"
    if [ ! -f "$CONFIG_FILE" ]; then
        echo -e "${YELLOW}Creando archivo de configuración base en /etc/sddm.conf...${NC}"
        sddm --example-config > /etc/sddm.conf
    fi
fi

# Modificar o añadir la sección [Theme] con el nombre exacto
if grep -q "\[Theme\]" "$CONFIG_FILE"; then
    # Si la sección [Theme] existe, modificamos o añadimos Current
    sed -i '/^\[Theme\]/,/^\[/ { s/^Current=.*/Current=Sugar-Candy/ }' "$CONFIG_FILE"
    # Si 'Current=' no existía dentro de [Theme], lo insertamos debajo
    if ! grep -q "^Current=Sugar-Candy" "$CONFIG_FILE"; then
        sed -i '/^\[Theme\]/a Current=Sugar-Candy' "$CONFIG_FILE"
    fi
else
    # Si la sección [Theme] no existe de ninguna forma, la añadimos al final
    echo -e "\n[Theme]\nCurrent=Sugar-Candy" >> "$CONFIG_FILE"
fi

echo -e "${GREEN}✔ Configuración aplicada en $CONFIG_FILE${NC}"

# 5. Verificación final mediante el entorno de test de SDDM
echo -e "\n${BLUE}[4/4] Lanzando prueba de pantalla gráfica...${NC}"
echo -e "${YELLOW}Se abrirá una ventana de prueba. Si ves el tema correctamente, ciérrala para finalizar.${NC}"
sleep 2

# Ejecutamos el entorno de prueba simulando el greeter (vía sudo para el usuario real si estás en Wayland)
if [ -n "$SUDO_USER" ]; then
    su - "$SUDO_USER" -c "sddm-greeter --test-mode --theme $THEME_DIR"
else
    sddm-greeter --test-mode --theme "$THEME_DIR"
fi

echo -e "\n${GREEN}=== ¡Proceso Completado Exitosamente! ===${NC}"

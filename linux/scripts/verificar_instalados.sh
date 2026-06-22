#!/usr/bin/env bash

# ====================================================
# Script: verificar_instalados.sh
# Uso: ./verificar_instalados.sh lista_de_paquetes.txt
# ====================================================

ROJO="\033[0;31m"
VERDE="\033[0;32m"
AMARILLO="\033[0;33m"
AZUL="\033[0;34m"
CYAN="\033[0;36m"
RESET="\033[0m"
TACHADO="\033[9m"

# Verificar archivo
if [[ -z "$1" ]]; then
    echo -e "${ROJO}✗ Uso: $0 archivo_con_paquetes.txt${RESET}"
    exit 1
fi

ARCHIVO="$1"

if [[ ! -f "$ARCHIVO" ]]; then
    echo -e "${ROJO}✗ Archivo no encontrado: $ARCHIVO${RESET}"
    exit 1
fi

# Verificar si existe gum (pero no fallar)
if command -v gum &> /dev/null; then
    USAR_GUM=true
else
    USAR_GUM=false
fi

# Leer paquetes (ignorar comentarios y vacíos)
mapfile -t PAQUETES < <(grep -v '^#' "$ARCHIVO" | grep -v '^$' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

if [[ ${#PAQUETES[@]} -eq 0 ]]; then
    echo -e "${AMARILLO}⚠ El archivo está vacío o solo tiene comentarios${RESET}"
    exit 0
fi

# Función para verificar si está instalado
esta_instalado() {
    local pkg="$1"
    pacman -Q "$pkg" &>/dev/null 2>&1 || yay -Q "$pkg" &>/dev/null 2>&1
}

# Función para obtener descripción de paquete NO instalado (desde AUR)
obtener_descripcion() {
    local pkg="$1"
    # Buscar en AUR con yay
    local desc=$(yay -Si "$pkg" 2>/dev/null | grep -i "^Descripción" | head -1 | cut -d':' -f2- | sed 's/^ //')
    
    if [[ -z "$desc" ]]; then
        desc="No se pudo obtener descripción"
    fi
    
    echo "$desc"
}

# Cabecera
echo ""
echo -e "${CYAN}════════════════════════════════════════════════════════════${RESET}"
echo -e "${AZUL}📦 VERIFICANDO PAQUETES DESDE: $(basename "$ARCHIVO")${RESET}"
echo -e "${CYAN}════════════════════════════════════════════════════════════${RESET}"
echo ""

# Variables para resumen
INSTALADOS=0
NO_INSTALADOS=0
LISTA_NO_INSTALADOS=()

# Mostrar cada paquete
for pkg in "${PAQUETES[@]}"; do
    if esta_instalado "$pkg"; then
        echo -e "${VERDE}✓${RESET} ${AZUL}$pkg${RESET}"
        echo -e "  ${VERDE}✅ Estado: Instalado${RESET}"
        echo ""
        ((INSTALADOS++))
    else
        echo -e "${ROJO}✗${RESET} ${TACHADO}$pkg${RESET}"
        echo -e "  ${ROJO}❌ Estado: No instalado${RESET}"
        
        # Obtener descripción del paquete (desde AUR)
        echo -e "  ${AMARILLO}📝 Descripción:${RESET} $(obtener_descripcion "$pkg")"
        echo -e "  ${CYAN}💡 Para instalar: yay -S $pkg${RESET}"
        echo ""
        ((NO_INSTALADOS++))
        LISTA_NO_INSTALADOS+=("$pkg")
    fi
done

# Resumen final
echo -e "${CYAN}════════════════════════════════════════════════════════════${RESET}"
echo -e "${VERDE}✅ Instalados: $INSTALADOS${RESET}"
echo -e "${ROJO}❌ No instalados: $NO_INSTALADOS${RESET}"
echo -e "${AZUL}📦 Total: ${#PAQUETES[@]}${RESET}"

if [[ $NO_INSTALADOS -gt 0 ]]; then
    PORCENTAJE=$((INSTALADOS * 100 / ${#PAQUETES[@]}))
    echo -e "${CYAN}📊 Progreso: $PORCENTAJE% completado${RESET}"
    echo ""
    echo -e "${AMARILLO}💡 Comando para instalar todos los faltantes:${RESET}"
    echo -e "${CYAN}yay -S ${LISTA_NO_INSTALADOS[*]}${RESET}"
fi

echo -e "${CYAN}════════════════════════════════════════════════════════════${RESET}"
echo ""

# Si hay gum, mostrar versión simplificada al final (opcional)
if [[ "$USAR_GUM" == true ]] && [[ $NO_INSTALADOS -gt 0 ]]; then
    echo -e "${AMARILLO}🎨 Presiona Enter para ver versión con gum o Ctrl+C para salir${RESET}"
    read -t 3 -n 1 || true
fi

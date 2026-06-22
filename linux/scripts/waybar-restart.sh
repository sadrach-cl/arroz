#!/bin/bash

# Detectar el compositor en uso
if [[ "$XDG_SESSION_TYPE" == "wayland" ]]; then
    # Buscar el proceso del compositor
    if pgrep -x "sway" > /dev/null; then
        COMPOSITOR="sway"
    elif pgrep -x "Hyprland" > /dev/null; then
        COMPOSITOR="hyprland"
    else
        # Intentar detectar por variable de entorno
        if [[ -n "$SWAYSOCK" ]]; then
            COMPOSITOR="sway"
        elif [[ -n "$HYPRLAND_INSTANCE_SIGNATURE" ]]; then
            COMPOSITOR="hyprland"
        else
            COMPOSITOR="desconocido"
        fi
    fi
else
    COMPOSITOR="desconocido"
fi

# Matar instancias existentes de waybar
pkill -x waybar

# Iniciar waybar con la configuración adecuada
if [[ "$COMPOSITOR" == "sway" ]]; then
    setsid waybar -c ~/.config/waybar/sway.jsonc >/dev/null 2>&1 &
elif [[ "$COMPOSITOR" == "hyprland" ]]; then
    setsid waybar -c ~/.config/waybar/config.jsonc >/dev/null 2>&1 &
else
    # Si no se detecta ninguno de los dos, usar el config.jsonc por defecto
    echo "No se detectó Sway o Hyprland, usando configuración por defecto"
    setsid waybar >/dev/null 2>&1 &
fi

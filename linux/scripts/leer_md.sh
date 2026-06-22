#!/bin/bash

# Nombre del script: leer_md.sh
# Descripción: Visor de archivos Markdown en la terminal usando Glamour.

# 1. Verificar si glamour está instalado
if ! command -v glamour &> /dev/null; then
    echo "Error: 'glamour' no está instalado."
    echo "Puedes instalarlo desde: https://github.com/charmbracelet/glamour"
    exit 1
fi

# 2. Verificar si se proporcionó un argumento (el archivo)
if [ $# -eq 0 ]; then
    echo "Uso: $0 <archivo.md>"
    exit 1
fi

ARCHIVO="$1"

# 3. Verificar si el archivo existe y es un archivo regular
if [ ! -f "$ARCHIVO" ]; then
    echo "Error: El archivo '$ARCHIVO' no existe o no es válido."
    exit 1
fi

# 4. Detectar el estilo de la terminal (oscuro por defecto)
# Glamour soporta estilos como 'dark', 'light', o rutas a archivos JSON de estilos.
ESTILO="dark"

# (Opcional) Intentar detectar si la terminal es clara. 
# Nota: COLORFGBG no siempre está disponible, pero es un buen intento nativo.
if [[ "$COLORFGBG" =~ ;15$ ]]; then
    ESTILO="light"
fi

# 5. Renderizar el archivo Markdown
# Usamos 'less -r' para permitir que los códigos de color ANSI de glamour se muestren correctamente
# y podamos navegar por el archivo si es muy largo.
glamour --style "$ESTILO" "$ARCHIVO" | less -r

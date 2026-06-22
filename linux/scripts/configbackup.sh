#!/usr/bin/env bash

CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/proyectos/sadrach-cl/linux"

# Listar carpetas disponibles en ~/.config
mapfile -t carpetas < <(find "$CONFIG_DIR" -maxdepth 1 -mindepth 1 -type d -printf "%f\n" | sort)

if [[ ${#carpetas[@]} -eq 0 ]]; then
  gum log --level error "No se encontraron carpetas en $CONFIG_DIR"
  exit 1
fi

# Seleccionar carpeta con gum
seleccion=$(printf '%s\n' "${carpetas[@]}" | gum filter --height 20 --placeholder "Busca la carpeta a respaldar...")

if [[ -z "$seleccion" ]]; then
  gum log --level warn "No se seleccionó ninguna carpeta. Saliendo."
  exit 0
fi

ORIGEN="$CONFIG_DIR/$seleccion"
DESTINO="$BACKUP_DIR/$seleccion"

# Mostrar resumen y confirmar
echo ""
gum style --border rounded --padding "1 2" --foreground 212 \
  "Carpeta seleccionada: $(gum style --bold "$seleccion")" \
  "" \
  "  Origen:  $ORIGEN" \
  "  Destino: $DESTINO" \
  "  Symlink: $ORIGEN → $DESTINO"
echo ""

if ! gum confirm "¿Confirmas la operación?"; then
  gum log --level warn "Operación cancelada."
  exit 0
fi

# 1. Crear directorio destino si no existe
mkdir -p "$BACKUP_DIR"

# 2. Copiar carpeta al destino
gum spin --title "Copiando $seleccion a $BACKUP_DIR..." -- cp -r "$ORIGEN" "$BACKUP_DIR/"

if [[ $? -ne 0 ]]; then
  gum log --level error "Error al copiar la carpeta."
  exit 1
fi

gum log --level info "Copia completada: $DESTINO"

# 3. Borrar carpeta original
rm -rf "$ORIGEN"
gum log --level info "Carpeta original eliminada: $ORIGEN"

# 4. Crear symlink
ln -sf "$DESTINO" "$ORIGEN"
gum log --level info "Symlink creado: $ORIGEN → $DESTINO"

# Verificar
echo ""
gum style --border rounded --padding "1 2" --foreground 82 "✓ Todo listo" "" "$(ls -la "$CONFIG_DIR" | grep "$seleccion")"

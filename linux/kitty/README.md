# Configuración de kitty

Configuración personal para el [emulador de terminal kitty](https://sw.kovidgoyal.net/kitty/).

## Características

- **Tema Catppuccin Mocha** vía `current-theme.conf`
- **Barra de pestañas personalizada** (`tab_bar.py`) con separadores estilo wezterm /
- Atajos compatibles con macOS usando `super` (CMD) y `alt`
- Padding mínimo, decoraciones de ventana ocultas (solo título)

### Colores de la barra de pestañas

| | Fondo | Texto |
|---|---|---|
| **Pestaña activa** | `#363a4f` | `#8bd5ca` |
| **Pestaña inactiva** | `#24273a` | `#b4befe` |

## Archivos

| Archivo | Descripción |
|---------|-------------|
| `kitty.conf` | Configuración principal |
| `current-theme.conf` | Esquema de colores Catppuccin Mocha |
| `tab_bar.py` | Dibujado personalizado de la barra de pestañas |

## Atajos

### Super (CMD)
| Atajo | Acción |
|-------|--------|
| `super + c` | Copiar al portapapeles |
| `super + v` | Pegar desde portapapeles |
| `super + t` | Nueva pestaña |
| `super + w` | Cerrar pestaña |
| `super + n` | Nueva ventana de SO |
| `super + r` | Recargar configuración |

### Alt
| Atajo | Acción |
|-------|--------|
| `alt + -` / `alt + =` | Disminuir / aumentar tamaño de fuente |
| `alt + 0` | Restablecer tamaño de fuente a 12 |
| `alt + enter` | Pantalla completa |
| `alt + 1-5` | Ir a pestaña 1-5 |
| `alt + tab` | Siguiente pestaña |

### Ctrl
| Atajo | Acción |
|-------|--------|
| `ctrl + left` / `ctrl + right` | Pestaña anterior / siguiente |

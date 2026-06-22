local wezterm = require("wezterm")

-- Constructor de configuración (forma moderna y recomendada)
local c = wezterm.config_builder()

-- ─────────────────────────────────────────
-- Teclas personalizadas (archivo externo)
-- ─────────────────────────────────────────
require("keys").apply(c)

-- ─────────────────────────────────────────
-- Fuente
-- ─────────────────────────────────────────
c.font = wezterm.font_with_fallback({
	"SFMono Nerd Font Mono",
	"Symbols Nerd Font", -- fallback para íconos
})
c.font_size = 12

-- ─────────────────────────────────────────
-- Ventana
-- ─────────────────────────────────────────
c.enable_wayland = false
c.window_decorations = "RESIZE" -- sin barra de título, solo redimensionable
c.window_padding = { left = 5, right = 3, top = 3, bottom = 3 }
c.window_frame = { font_size = 14 } -- fuente de la barra de tabs nativa
c.adjust_window_size_when_changing_font_size = false

-- Atenúa los paneles inactivos (solo brillo, sin tocar saturación)
c.inactive_pane_hsb = {
	saturation = 1.0,
	brightness = 0.8,
}

-- ─────────────────────────────────────────
-- Comportamiento general
-- ─────────────────────────────────────────
c.audible_bell = "Disabled"
c.default_cursor_style = "BlinkingBar"
c.hide_mouse_cursor_when_typing = true
c.warn_about_missing_glyphs = false

-- Código 130 = Ctrl+C sobre proceso: no se trata como error al cerrar
c.clean_exit_codes = { 130 }

-- Tamaño de fuente en la paleta de comandos
c.command_palette_font_size = 14

-- Shell por defecto (descomenta y ajusta si no usas el shell del sistema)
-- c.default_prog = { "/usr/bin/zsh", "-l" }

-- ─────────────────────────────────────────
-- Tema: Catppuccin (el plugin maneja light/dark automáticamente)
-- ─────────────────────────────────────────
wezterm.plugin.require("https://github.com/catppuccin/wezterm").apply_to_config(c, {
	sync = true,
	sync_flavors = { light = "latte", dark = "mocha" },
})

-- ─────────────────────────────────────────
-- Barra de estado (wezterm-bar)
-- ─────────────────────────────────────────
wezterm.plugin.require("https://github.com/nekowinston/wezterm-bar").apply_to_config(c, {
	position = "bottom",
	max_width = 12,
	dividers = "rounded",
	indicator = {
		leader = {
			enabled = true,
			off = " ",
			on = " ",
		},
		mode = {
			enabled = true, -- activa si quieres ver RESIZE/VISUAL/SEARCH
			names = {
				resize_mode = "RESIZE",
				copy_mode = "VISUAL",
				search_mode = "SEARCH",
			},
		},
	},
	tabs = {
		numerals = "arabic",
		pane_count = "superscript", -- muestra cantidad de paneles en superíndice
		brackets = {
			active = { "", ":" },
			inactive = { "", ":" },
		},
	},
	clock = {
		enabled = true,
		format = "%H:%M",
	},
})

return c

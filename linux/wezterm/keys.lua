local wezterm = require("wezterm")
local act = wezterm.action

local shortcuts = {}

local function map(key, mods, action)
	table.insert(shortcuts, { key = key, mods = mods, action = action })
end

-- ─────────────────────────────────────────
-- Estado global: visibilidad de la barra de tabs
-- ─────────────────────────────────────────
if wezterm.GLOBAL.enable_tab_bar == nil then
	wezterm.GLOBAL.enable_tab_bar = true
end

local toggleTabBar = wezterm.action_callback(function(window)
	wezterm.GLOBAL.enable_tab_bar = not wezterm.GLOBAL.enable_tab_bar
	window:set_config_overrides({
		enable_tab_bar = wezterm.GLOBAL.enable_tab_bar,
	})
end)

-- ─────────────────────────────────────────
-- Seleccionar y abrir URL visible en pantalla
-- ─────────────────────────────────────────
local openUrl = act.QuickSelectArgs({
	label = "abrir url",
	patterns = { "https?://\\S+" },
	action = wezterm.action_callback(function(window, pane)
		local url = window:get_selection_text_for_pane(pane)
		wezterm.open_with(url)
	end),
})

-- ─────────────────────────────────────────
-- Estilo Mac: SUPER para acciones comunes
-- ─────────────────────────────────────────
map("c",     "SUPER",       act.CopyTo("Clipboard"))
map("v",     "SUPER",       act.PasteFrom("Clipboard"))
map("z",     "SUPER",       act.SendKey({ key = "z", mods = "CTRL" }))  -- deshacer (equivalente Ctrl+Z)
map("t",     "SUPER",       act.SpawnTab("CurrentPaneDomain"))           -- nueva tab
map("w",     "SUPER",       act.CloseCurrentTab({ confirm = true }))     -- cerrar tab
map("n",     "SUPER",       act.SpawnWindow)                             -- nueva ventana
map("f",     "SHIFT|SUPER", act.Search({ CaseInSensitiveString = "" }))  -- buscar en el terminal

-- ─────────────────────────────────────────
-- Navegación entre tabs: ALT + número
-- ─────────────────────────────────────────
map("1",   "ALT", act.ActivateTab(0))
map("2",   "ALT", act.ActivateTab(1))
map("3",   "ALT", act.ActivateTab(2))
map("4",   "ALT", act.ActivateTab(3))
map("5",   "ALT", act.ActivateTab(4))
map("Tab", "ALT", act.ActivateTabRelative(1))        -- mostrar/ocultar barra de tabs

-- ─────────────────────────────────────────
-- Tamaño de fuente y utilidades: ALT
-- ─────────────────────────────────────────
map("-",     "ALT", act.DecreaseFontSize)
map("=",     "ALT", act.IncreaseFontSize)
map("0",     "ALT", act.ResetFontSize)
map("o",     "ALT", openUrl)
map("R",     "ALT", act.ReloadConfiguration)
map("p",     "ALT", act.ActivateCommandPalette)
map("Enter", "ALT", act.ToggleFullScreen)

-- ─────────────────────────────────────────
-- Exportar
-- ─────────────────────────────────────────
local M = {}

M.apply = function(c)
	c.keys = shortcuts
	c.disable_default_key_bindings = true
end

return M

---- MIS PROGRAMAS ----
local terminal = "kitty"
local fileManager = "dolphin"
---local menu        = "rofi -show drun"
local menu = "fuzzel"
local kbd = "hyprctl switchxkblayout current next"
local termfloat = "foot"

---- ATAJOS DE TECLADO ----
local mainMod = "SUPER"

local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Cerrar ventana activa" })
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "Abrir terminal (wezterm)" })
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd(kbd), { description = "Cambiar distribución de teclado" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager), { description = "Abrir gestor de archivos (dolphin)" })
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Bloquear pantalla" })
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }), { description = "Alternar modo flotante" })
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu), { description = "Abrir lanzador de aplicaciones (rofi)" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Alternar pseudotiling" })
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { description = "Alternar dirección del split (dwindle)" })
hl.bind(
	mainMod .. " + SHIFT + V",
	hl.dsp.exec_cmd("alacritty --class clipse -e 'clipse'"),
	{ description = "Abrir gestor de portapapeles (clipse)" }
)
hl.bind(
	mainMod .. " + SHIFT + E",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"),
	{ description = "Cerrar sesión" }
)
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(termfloat), { description = "Abrir terminal flotante (kitty)" })

-- Foco entre ventanas
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }), { description = "Mover foco a la izquierda" })
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }), { description = "Mover foco a la derecha" })
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }), { description = "Mover foco arriba" })
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }), { description = "Mover foco abajo" })

-- Mover ventana en el layout
hl.bind(
	mainMod .. " + SHIFT + left",
	hl.dsp.window.move({ direction = "left" }),
	{ description = "Mover ventana a la izquierda" }
)
hl.bind(
	mainMod .. " + SHIFT + right",
	hl.dsp.window.move({ direction = "right" }),
	{ description = "Mover ventana a la derecha" }
)
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }), { description = "Mover ventana arriba" })
hl.bind(
	mainMod .. " + SHIFT + down",
	hl.dsp.window.move({ direction = "down" }),
	{ description = "Mover ventana abajo" }
)

-- Cambiar / mover ventana al workspace 1-10
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Ir al workspace " .. i })
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i }),
		{ description = "Mover ventana al workspace " .. i }
	)
end

-- Scratchpad especial "magic"
hl.bind(
	mainMod .. " + S",
	hl.dsp.workspace.toggle_special("magic"),
	{ description = "Mostrar/ocultar scratchpad magic" }
)
hl.bind(
	mainMod .. " + SHIFT + S",
	hl.dsp.window.move({ workspace = "special:magic" }),
	{ description = "Enviar ventana al scratchpad magic" }
)

-- Mover y redimensionar con ratón
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Arrastrar ventana flotante" })
hl.bind(
	mainMod .. " + mouse:273",
	hl.dsp.window.resize(),
	{ mouse = true, description = "Redimensionar ventana flotante" }
)

-- Redimensionar con teclado
hl.bind(
	mainMod .. " + ALT + right",
	hl.dsp.window.resize({ x = 10, y = 0, relative = true }),
	{ repeating = true, description = "Ampliar ventana hacia la derecha" }
)
hl.bind(
	mainMod .. " + ALT + left",
	hl.dsp.window.resize({ x = -10, y = 0, relative = true }),
	{ repeating = true, description = "Reducir ventana hacia la izquierda" }
)
hl.bind(
	mainMod .. " + ALT + up",
	hl.dsp.window.resize({ x = 0, y = -10, relative = true }),
	{ repeating = true, description = "Reducir ventana hacia arriba" }
)
hl.bind(
	mainMod .. " + ALT + down",
	hl.dsp.window.resize({ x = 0, y = 10, relative = true }),
	{ repeating = true, description = "Ampliar ventana hacia abajo" }
)

-- Volumen
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume 5"),
	{ locked = true, repeating = true, description = "Subir volumen" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("swayosd-client --output-volume -5"),
	{ locked = true, repeating = true, description = "Bajar volumen" }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),
	{ locked = true, repeating = true, description = "Silenciar/activar altavoz" }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),
	{ locked = true, repeating = true, description = "Silenciar/activar micrófono" }
)

-- Brillo de pantalla
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("swayosd-client --brightness +10"),
	{ locked = true, repeating = true, description = "Aumentar brillo de pantalla" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("swayosd-client --brightness -10"),
	{ locked = true, repeating = true, description = "Reducir brillo de pantalla" }
)

-- Brillo de teclado retroiluminado
hl.bind(
	"XF86kbdBrightnessUp",
	hl.dsp.exec_cmd("brightnessctl -d kbd_backlight -c leds set +5%"),
	{ locked = true, repeating = true, description = "Aumentar brillo del teclado" }
)
hl.bind(
	"XF86kbdBrightnessDown",
	hl.dsp.exec_cmd("brightnessctl -d kbd_backlight -c leds set 5%-"),
	{ locked = true, repeating = true, description = "Reducir brillo del teclado" }
)

-- Control de reproducción (requiere playerctl)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Siguiente pista" })
hl.bind(
	"XF86AudioPause",
	hl.dsp.exec_cmd("playerctl play-pause"),
	{ locked = true, description = "Pausar/reanudar reproducción" }
)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Reproducir/pausar" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Pista anterior" })

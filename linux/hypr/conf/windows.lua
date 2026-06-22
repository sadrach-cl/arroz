-- =============================================
-- TAGS
-- =============================================

-- Ventanas flotantes genéricas
hl.dsp.window.tag({ tag = "flota" })
-- Diálogos de archivos (open/save)
hl.dsp.window.tag({ tag = "picker" })


-- =============================================
-- REGLAS GLOBALES
-- =============================================

-- Suprimir maximize en todas las ventanas
hl.window_rule({
    match = { class = ".*" },
    suppress_event = "maximize"
})

-- Ignorar ventanas xwayland fantasma
-- Ignorar ventanas xwayland fantasma
hl.window_rule({
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_initial_focus = true
})
-- =============================================
-- TAG: flota  (float + center + size)
-- =============================================

-- Asignar tag flota por clase
hl.window_rule({
    match = { class = "^(kitty|bluetui|Impala|btop|Wiremix|org.gnome.NautilusPreviewer|Omarchy|About|clipse)$" },
    tag = "+flota"
})

-- Asignar tag flota a diálogos xwayland flotantes sin clase
hl.window_rule({
    match = { class = "^$", title = "^(save|copying|deleting|moving)$", float = true, pin = false },
    tag = "+flota"
})
-- Picture-in-Picture
hl.window_rule({
    match = { title = "^(Picture-in-Picture)$" },
    tag = "+flota",
    size = "300 300"
})

-- Aplicar float + center a todo lo que tenga tag flota
hl.window_rule({
    match = { tag = "flota" },
    float = true,
    center = true
})

-- Tamaños específicos por clase (dentro del grupo flota)
hl.window_rule({
    match = { class = "^(bluetui|Impala|btop|Wiremix|org.gnome.NautilusPreviewer|com.gabm.satty)$" },
    size = "800 600"
})
hl.window_rule({
    match = { class = "^(foot|kitty)$" },
    size = "700 300"
})
hl.window_rule({
    match = { class = "^About$" },
    size = "700 520"
})
hl.window_rule({
    match = { class = "^clipse$" },
    size = "622 652"
})


-- =============================================
-- TAG: picker  (diálogos open/save)
-- =============================================

hl.window_rule({
    match = { class = "^(xdg-desktop-portal-gtk|sublime_text)$" },
    tag = "+picker"
})

hl.window_rule({
    match = { tag = "picker", title = "^(Open.*Files?|Save.*Files?|All Files|Save)$" },
    float  = true,
    center = true,
    size   = "800 600"
})


-- =============================================
-- DIÁLOGOS DE FIREFOX / ZEN
-- =============================================

hl.window_rule({
    match = { class = "^(firefox|brave|brave-browser|zen)$", float = true },
    float = true,
    size  = "500 500"
})


-- =============================================
-- SCREENSAVER
-- =============================================

hl.window_rule({
    match = { class = "^Screensaver$" },
    fullscreen = true
})


-- =============================================
-- OPACIDAD FORZADA (videos / editores)
-- =============================================

hl.window_rule({
    match = { class = "^(zoom|vlc|mpv|org.kde.kdenlive|com.obsproject.Studio|com.github.PintaProject.Pinta|imv|org.gnome.NautilusPreviewer)$" },
    opacity = "1 1"
})



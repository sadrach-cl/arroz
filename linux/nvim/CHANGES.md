# Registro de Cambios

Historial de todos los cambios realizados durante la configuración.
Este archivo se eliminará una vez creado el repositorio git.

---

## 2026-06-20 - Configuración inicial

### Migración desde NvChad v2.5

- Backup de NvChad a `~/.config/nvim.bak/`
- Creada estructura nueva: `init.lua`, `lua/config.lua`, `lua/options.lua`, `lua/autocmds.lua`, `lua/mappings.lua`
- Creada estructura de plugins: `lua/plugins/{init,ui,lsp,snacks,treesitter}.lua`
- Instalados 18 plugins con lazy.nvim
- Mapeos originales preservados (`;`, `jk`, `<C-q>`, `<C-s>`, `<C-z>`, `<A-Left>`, `<A-Right>`)
- Mapeos nuevos añadidos (snacks picker/explorer/terminal, bufferline, sesiones, dashboard)
- README.md completo con estructura, plugins, keymaps, personalización y mantenimiento

### Plugins instalados

- `folke/lazy.nvim` - Gestor de plugins
- `catppuccin/nvim` - Tema
- `folke/snacks.nvim` - Picker, explorer, terminal, dashboard
- `folke/noice.nvim` + `MunifTanjim/nui.nvim` + `rcarriga/nvim-notify` - UI
- `nvim-lualine/lualine.nvim` - Barra de estado
- `akinsho/bufferline.nvim` - Barra de buffers
- `folke/which-key.nvim` - Ayuda de atajos
- `windwp/nvim-autopairs` - Auto-cierre
- `lukas-reineke/indent-blankline.nvim` - Guías de indentación
- `lewis6991/gitsigns.nvim` - Signos de git
- `folke/persistence.nvim` - Sesiones
- `neovim/nvim-lspconfig` + `williamboman/mason.nvim` + `williamboman/mason-lspconfig.nvim` - LSP
- `stevearc/conform.nvim` - Formateo
- `nvim-treesitter/nvim-treesitter` - Resaltado sintáctico

---

## 2026-06-20 - Fix: Catppuccin no encontrado

**Problema:** Al iniciar Neovim aparecía error `colorscheme catppuccin not found`.

**Causa:** lazy.nvim cargaba plugins de UI antes de que catppuccin estuviera disponible.

**Solución:**
- Agregado `lazy = false` en el spec de catppuccin (`plugins/init.lua`)
- Agregado `require("catppuccin").setup()` antes de `vim.cmd.colorscheme`
- Agregado `install.colorscheme = { "habamax" }` en config de lazy.nvim (built-in, no falla)

---

## 2026-06-20 - Fix: nvim-treesitter error de path

**Problema:** Error al cargar treesitter: `module 'nvim-treesitter.configs' not found`.

**Causa:** En el spec de treesitter se usaba `require("nvim-treesitter.configs").setup()` como valor de `config`, pero el path del módulo cambió en versiones recientes.

**Solución:** Cambiar de `config = function() ... end` a `opts = { ... }` (lazy.nvim llama a `require("treesitter").setup()` automáticamente).

---

## 2026-06-20 - Fix: lualine theme nil

**Problema:** lualine no mostraba colores del tema catppuccin.

**Causa:** El campo `theme` recibía `nil` porque `require("catppuccin.utils.lualine")()` no se evaluaba correctamente.

**Solución:** Cambiar el spec de lualine para usar `opts` como función:
```lua
opts = function()
  return {
    -- ...
    theme = require("catppuccin.utils.lualine")(),
  }
end
```

---

## 2026-06-20 - Fix: Comment.nvim no funcionaba (múltiples intentos)

**Problema:** `gcc`, `gc` y `<leader>/` no comentaban el código.

**Causa:** El plugin usaba `expr = true` con `g@$` como operatorfunc, que no funcionaba correctamente en ciertos contextos (llamadas desde mappings, headless mode).

**Soluciones intentadas (todas fallaron):**
1. `opts = {}` con mappings por defecto del plugin
2. `opts = { mappings = false }` + mapeos manuales con `require("Comment.api")`
3. `keys = { ... }` de lazy.nvim para lazy-loading
4. `lazy = false` con mappings directos

**Solución final:** Eliminar Comment.nvim completamente y usar el commenting **integrado de Neovim 0.10+** (`gcc`, `gc`).

---

## 2026-06-20 - Fix: `<leader>/` no funcionaba

**Problema:** Mapeando `<leader>/` a `gcc` con `vim.keymap.set("n", "<leader>/", "gcc")`, la tecla no hacía nada.

**Causa:** El commenting built-in de Neovim usa `operatorfunc` que no se ejecuta con `vim.cmd("normal! gcc")`. Necesita que las teclas se inyecten en el typeahead buffer.

**Solución:**
```lua
-- Normal
map("n", "<leader>/", function() vim.fn.feedkeys("gcc", "x") end)

-- Visual
map("v", "<leader>/", function()
  local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
  vim.fn.feedkeys(esc .. "gcgv", "xt")
end)
```

**Explicación:**
- `vim.fn.feedkeys("gcc", "x")` - Inyecta las teclas y las ejecuta inmediatamente
- `esc .. "gcgv"` con flag `"xt"` - Sale de visual, ejecuta `gc` (toggle comment), re-selecciona con `gv`

---

## 2026-06-20 - Fix: Auto-save al salir de insert

**Problema:** El autosave no funcionaba con `CursorHoldI`.

**Causa:** El orden del callback estaba mal: primero ejecutaba `stopinsert` y luego intentaba guardar, pero `stopinsert` interfería con el estado del buffer.

**Solución:** Cambiar el orden en `autocmds.lua`:
```lua
callback = function()
  if vim.bo.modified and vim.bo.buftype == "" then
    pcall(vim.cmd, "silent! w")  -- Guardar primero
  end
  vim.cmd "stopinsert"  -- Luego salir de insert
end
```

---

---

## 2026-06-21 - Reemplazo: snacks.explorer → neo-tree.nvim

### Cambios

- **Removido** el explorador de `snacks.nvim` (se desactivó `explorer.enabled`)
- **Agregado** `nvim-neo-tree/neo-tree.nvim` como reemplazo
- **Configuración** de neo-tree: rama v3.x, git status, seguimiento de archivo activo (sin cambiar CWD), file watcher, iconos personalizados
- **Actualizados** los mapeos de `<leader>e`, agregado `<leader>ex` para cerrar

### Keymaps afectados

| Tecla | Antes | Ahora |
|---|---|---|
| `<leader>e` | `Snacks.explorer()` | `Neotree focus` con toggle (enfoca/alterna/vuelve a ventana anterior) |
| `<leader>ex` | — | `Neotree close` |
| `<leader>x` / `<leader>bd` | `bdelete` directo | Cambia a otro buffer listado primero, luego borra; si es el último, crea buffer vacío |

### Fixes incluidos

- **E344 con `tcd`**: agregado `update_cwd = false` en `follow_current_file` para evitar que neo-tree intente `tcd` sobre paths de archivos
- **nvim se cerraba al cerrar buffer**: ahora `close_buffer()` cambia a otro buffer listado antes de borrar, o crea uno vacío si es el último, usando `nvim_buf_delete` vía API directa

### Nueva dependencia

- `nvim-neo-tree/neo-tree.nvim` v3.x
- `nvim-lua/plenary.nvim` (dependencia de neo-tree)

### Archivos modificados

| Archivo | Cambios |
|---|---|
| `lua/plugins/snacks.lua` | Eliminada sección `explorer` |
| `lua/plugins/neo-tree.lua` | **Nuevo** — Config completa de neo-tree |
| `lua/mappings.lua` | `toggle_neotree()`, `close_buffer()`, nuevos mapeos |
| `README.md` | Estructura, plugins y keymaps actualizados |

## Archivos modificados

| Archivo | Cambios |
|---|---|
| `init.lua` | Bootstrap de lazy.nvim, carga de módulos |
| `lua/config.lua` | Config de lazy.nvim (install colorscheme) |
| `lua/options.lua` | Opciones de Neovim |
| `lua/autocmds.lua` | Auto-save con CursorHoldI |
| `lua/mappings.lua` | Todos los atajos de teclado |
| `lua/plugins/init.lua` | Catppuccin con lazy=false + setup |
| `lua/plugins/ui.lua` | noice, lualine, bufferline, which-key, etc. |
| `lua/plugins/lsp.lua` | Mason + lspconfig + conform |
| `lua/plugins/snacks.lua` | snacks.nvim (picker, explorer, terminal, dashboard) |
| `lua/plugins/treesitter.lua` | nvim-treesitter con opts |
| `lazy-lock.json` | Lock de versiones de plugins |
| `README.md` | Documentación completa |
| `CHANGES.md` | Este archivo |

---

## 2026-06-21 - Agregado blink.cmp (autocompletado)

### Cambios

- **Agregado** `saghen/blink.cmp` como motor de autocompletado (reemplaza la falta de nvim-cmp)
- **Agregado** `rafamadriz/friendly-snippets` como fuente de snippets
- **Actualizado** `lua/plugins/lsp.lua`: integración con blink.cmp usando `require("blink.cmp").get_lsp_capabilities()` y handlers de mason-lspconfig
- **Removida** dependencia directa de `nvim-lspconfig` como spec separado (ahora es dependencia de mason-lspconfig)

### Fixes incluidos

- **Servidor LSP no encontrado**: se cambió de `vim.lsp.enable()` a `mason-lspconfig.setup()` con handlers, que agrega Mason al PATH correctamente
- **Enter no aceptaba sugerencias**: se agregó `preselect = true` para pre-seleccionar el primer ítem y `["<CR>"] = { "accept", "fallback" }` para aceptar con Enter
- **blink.cmp no cargaba en InsertEnter**: se agregó `event = "InsertEnter"` al spec

### Archivos nuevos

| Archivo | Descripción |
|---|---|
| `lua/plugins/blink.lua` | Configuración de blink.cmp |

### Archivos modificados

| Archivo | Cambios |
|---|---|
| `lua/plugins/lsp.lua` | Migrado a mason-lspconfig con handlers + capabilities de blink.cmp |
| `README.md` | Sección de autocompletado, keymaps y plugin list |
| `CHANGES.md` | Esta entrada |

---

## 2026-06-21 - Agregado nvim-colorizer.lua

### Cambios

- **Agregado** `catgoose/nvim-colorizer.lua` — plugin de colorización de códigos de color
- **Soporta**: hex (#FF0000, #F00, #FF0000AA), rgb(), rgba(), hsl(), hsl(), colores nombrados (Blue, Red, etc.), CSS variables
- **Modo**: background (pinta el fondo del color)
- **Filetypes**: todos (*), css, html, lua, json, yaml, markdown

### Archivos modificados

| Archivo | Cambios |
|---|---|
| `lua/plugins/ui.lua` | Agregado spec de nvim-colorizer.lua |
| `README.md` | Agregado a la tabla de plugins UI |

# Neovim Config

Configuración personal de Neovim, migrada desde NvChad v2.5 a un setup propio y minimalista.

> Creada con ♥ por **opencode** (modelo `big-pickle`)

---

## Estructura de archivos

```
~/.config/nvim/
├── init.lua                  # Punto de entrada: bootstrap lazy.nvim
├── lazy-lock.json            # Lock de versiones de plugins
├── .stylua.toml              # Formateo Lua
├── lua/
│   ├── config.lua            # Config global de lazy.nvim
│   ├── options.lua           # Opciones de Neovim
│   ├── autocmds.lua          # Autocomandos
│   ├── mappings.lua          # Todos los atajos de teclado
│   └── plugins/
│       ├── init.lua          # Tema catppuccin + iconos
│       ├── snacks.lua        # snacks.nvim (picker, terminal, dashboard)
│       ├── neo-tree.lua      # neo-tree.nvim (explorador de archivos)
│       ├── ui.lua            # noice, lualine, bufferline, which-key, autopairs, indent, gitsigns, persistence
│       ├── blink.lua         # blink.cmp (autocompletado)
│       ├── lsp.lua           # mason, lspconfig, conform
│       └── treesitter.lua    # nvim-treesitter
```

---

## Plugins y qué hace cada uno

### Core

| Plugin | Función |
|---|---|
| `folke/lazy.nvim` | Gestor de plugins (moderno, lazy-loading) |
| `catppuccin/nvim` | Tema catppuccin (mocha por defecto) |

### Navegación y productividad

| Plugin | Componente | Función |
|---|---|---|
| `snacks.nvim` | `snacks.picker` | Buscador fuzzy (archivos, texto, buffers, ayuda, etc.) |
| `snacks.nvim` | `snacks.terminal` | Terminal flotante |
| `snacks.nvim` | `snacks.dashboard` | Pantalla de inicio con ASCII art |
| `neo-tree.nvim` | neo-tree | Explorador de archivos (árbol, git status, seguimiento de archivo activo) |

### UI / Interfaz

| Plugin | Función |
|---|---|
| `folke/noice.nvim` | Reemplaza la cmdline y mensajes con UI moderna |
| `MunifTanjim/nui.nvim` | Dependencia de noice (componentes UI) |
| `rcarriga/nvim-notify` | Notificaciones estilo VS Code (para noice) |
| `nvim-lualine/lualine.nvim` | Barra de estado inferior |
| `akinsho/bufferline.nvim` | Barra de buffers (pestañas) |
| `folke/which-key.nvim` | Ventana emergente con atajos disponibles |
| `lukas-reineke/indent-blankline.nvim` | Guías de indentación |
| `catgoose/nvim-colorizer.lua` | Coloriza códigos de color (#FF0000, rgb(), hsl(), etc.) |
| `nvim-tree/nvim-web-devicons` | Iconos de archivos |

### Edición y autocompletado

| Plugin | Función |
|---|---|
| `saghen/blink.cmp` | Autocompletado con LSP, snippets, paths y buffer |
| `rafamadriz/friendly-snippets` | Colección de snippets predefinidos |
| `windwp/nvim-autopairs` | Auto-cierre de paréntesis, corchetes, etc. |
| `folke/persistence.nvim` | Guardado y carga de sesiones |

> **Nota:** El commenting (`gcc`, `gc`, `<leader>/`) usa el commenting **integrado de Neovim 0.10+**, no requiere plugin adicional.

### LSP y herramientas de desarrollo

| Plugin | Función |
|---|---|
| `neovim/nvim-lspconfig` | Configuración de servidores LSP |
| `williamboman/mason.nvim` | Instalador de LSP, linters, formatters |
| `williamboman/mason-lspconfig.nvim` | Puente entre mason y lspconfig |
| `stevearc/conform.nvim` | Formateo automático al guardar |

### Resaltado de sintaxis

| Plugin | Función |
|---|---|
| `nvim-treesitter/nvim-treesitter` | Parseo y resaltado sintáctico avanzado |

### Git

| Plugin | Función |
|---|---|
| `lewis6991/gitsigns.nvim` | Signos de git en el gutter (añadidos, modificados, eliminados) |

---

## Atajos de teclado

### Tus atajos originales (preservados)

| Tecla | Acción |
|---|---|
| `;` | Modo comando (`:`) |
| `jk` (modo insert) | Salir a modo normal (`<ESC>`) |
| `<C-q>` | Guardar y salir (`:wq!`) |
| `<C-s>` | Guardar archivo (`:w`) |
| `<C-z>` | Deshacer (`:u`) |
| `<A-Left>` | Reducir ancho de ventana |
| `<A-Right>` | Aumentar ancho de ventana |

### Buscador (snacks.picker)

| Tecla | Acción |
|---|---|
| `<leader>ff` | Buscar archivos (smart) |
| `<leader>fg` | Buscar texto (live grep) |
| `<leader>fb` | Lista de buffers abiertos |
| `<leader>fh` | Buscar en ayuda de Neovim |
| `<leader>fr` | Archivos recientes |
| `<leader>fo` | Proyectos |
| `<leader>fk` | Atajos de teclado |

### Explorador y terminal

| Tecla | Acción |
|---|---|
| `<leader>e` | Alternar foco al explorador (abre si cerrado, enfoca si abierto, vuelve si enfocado) |
| `<leader>ex` | Cerrar explorador de archivos |
| `<C-\>` | Alternar terminal |
| `<leader>ft` | Alternar terminal |

### Buffers

| Tecla | Acción |
|---|---|
| `<Tab>` | Siguiente buffer |
| `<S-Tab>` | Buffer anterior |
| `<leader>x` | Cerrar buffer (cambia a otro buffer si hay más de uno, crea buffer vacío si es el último) |
| `<leader>bd` | Eliminar buffer (ídem `<leader>x`) |

### Ventanas

| Tecla | Acción |
|---|---|
| `<leader>v` | Dividir vertical |
| `<leader>s` | Dividir horizontal |
| `<leader>q` | Salir de todo (`:qa`) |
| `<leader>w` | Guardar archivo |

### Sesiones

| Tecla | Acción |
|---|---|
| `<leader>ss` | Guardar sesión |
| `<leader>sl` | Cargar sesión |
| `<leader>sd` | Detener autoguardado |

### Autocompletado

| Tecla | Acción |
|---|---|
| `Enter` | Aceptar sugerencia seleccionada |
| `Tab` | Siguiente sugerencia |
| `S-Tab` | Sugerencia anterior |
| `Ctrl-e` | Cerrar menú de autocompletado |
| `Ctrl-n` / `Ctrl-p` | Siguiente / anterior (alternativa) |

> Las sugerencias aparecen automáticamente al escribir. La primera opción viene pre-seleccionada.

### Otros

| Tecla | Acción |
|---|---|
| `<leader>/` | Comentar/descomentar línea (normal) o selección (visual) — usa commenting built-in de Neovim 0.10+ |
| `<C-a>` | Seleccionar todo el texto |
| `<leader>d` | Abrir dashboard |
| `<leader>u` | Alternar números de línea |
| `<leader>h` | Limpiar resaltado de búsqueda |

---

## Personalización

### Agregar un plugin

En `lua/plugins/`, creá un archivo o agregá el spec:

```lua
return {
  {
    "usuario/repo",
    event = "VeryLazy",  -- o el evento que corresponda
    opts = {
      -- configuración
    },
  },
}
```

### Cambiar el tema

Editá `lua/plugins/init.lua`. Por ejemplo, para cambiar el flavor de catppuccin:

```lua
require("catppuccin").setup({
  flavour = "latte",  -- mocha, macchiato, frappe, latte
})
vim.cmd.colorscheme "catppuccin"
```

### Agregar un LSP

Editá `lua/plugins/lsp.lua`, agregá el nombre del servidor en `ensure_installed` y en la lista de handlers:

```lua
require("mason-lspconfig").setup({
  ensure_installed = { "html", "cssls", "lua_ls", "pyright" },
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup({ capabilities = capabilities })
    end,
  },
})
```

---

## Mantenimiento

### Actualizar plugins

```bash
nvim --headless "+Lazy! sync" +qa
```

O desde dentro de Neovim: `:Lazy` → `S`.

### Backup

```bash
cp -a ~/.config/nvim ~/.config/nvim.bak.$(date +%Y%m%d)
```

Para restaurar la configuración anterior (NvChad):

```bash
mv ~/.config/nvim ~/.config/nvim.custom
mv ~/.config/nvim.bak ~/.config/nvim
```

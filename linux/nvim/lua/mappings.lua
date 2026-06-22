local map = vim.keymap.set

-- Tus mappings originales (preservados exactamente)
map("n", ";", ":", { desc = "Modo comando" })
map("i", "jk", "<ESC>")
map({ "n", "i", "v" }, "<C-q>", "<cmd> wq! <cr>", { desc = "Guardar y salir" })
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>", { desc = "Guardar" })
map({ "n", "i", "v" }, "<C-z>", "<cmd> u <cr>", { desc = "Deshacer" })
map({ "n", "i", "v" }, "<A-Left>", "<C-w><", { desc = "Reducir ancho ventana" })
map({ "n", "i", "v" }, "<A-Right>", "<C-w>>", { desc = "Aumentar ancho ventana" })

-- snacks picker
map("n", "<leader>ff", function()
  Snacks.picker.smart()
end, { desc = "Buscar archivos" })
map("n", "<leader>fg", function()
  Snacks.picker.grep()
end, { desc = "Buscar texto" })
map("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Lista de buffers" })
map("n", "<leader>fh", function()
  Snacks.picker.help()
end, { desc = "Ayuda" })
map("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "Archivos recientes" })
map("n", "<leader>fo", function()
  Snacks.picker.projects()
end, { desc = "Proyectos" })
map("n", "<leader>fk", function()
  Snacks.picker.keymaps()
end, { desc = "Atajos de teclado" })

-- neo-tree explorador de archivos
local function toggle_neotree()
  local current_win = vim.api.nvim_get_current_win()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.api.nvim_buf_get_option(buf, "filetype") == "neo-tree" then
      if win == current_win then
        vim.cmd("wincmd p")
      else
        vim.api.nvim_set_current_win(win)
      end
      return
    end
  end
  vim.cmd("Neotree focus")
end
map("n", "<leader>e", toggle_neotree, { desc = "Alternar foco explorador" })
map("n", "<leader>ex", "<cmd>Neotree close<CR>", { desc = "Cerrar explorador" })

-- snacks terminal
map({ "n", "t" }, "<C-\\>", function()
  Snacks.terminal()
end, { desc = "Alternar terminal" })
map({ "n", "t" }, "<leader>ft", function()
  Snacks.terminal()
end, { desc = "Alternar terminal" })

-- snacks dashboard
map("n", "<leader>d", function()
  Snacks.dashboard()
end, { desc = "Abrir dashboard" })

-- sesiones (persistence.nvim)
map("n", "<leader>ss", function()
  require("persistence").save()
end, { desc = "Guardar sesión" })
map("n", "<leader>sl", function()
  require("persistence").load()
end, { desc = "Cargar sesión" })
map("n", "<leader>sd", function()
  require("persistence").stop()
end, { desc = "Detener autoguardado" })

-- navegación de buffers
map("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "Siguiente buffer" })
map("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Buffer anterior" })
local function close_buffer()
  local bufnr = vim.api.nvim_get_current_buf()
  local listed = vim.fn.getbufinfo({ buflisted = true })
  if #listed > 1 then
    for _, buf in ipairs(listed) do
      if buf.bufnr ~= bufnr then
        vim.api.nvim_set_current_buf(buf.bufnr)
        break
      end
    end
    pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
  else
    vim.cmd("enew")
    pcall(vim.api.nvim_buf_delete, bufnr, { force = true })
  end
end
map("n", "<leader>x", close_buffer, { desc = "Cerrar buffer" })
map("n", "<leader>bd", close_buffer, { desc = "Eliminar buffer" })

-- manejo de ventanas
map("n", "<leader>v", "<C-w>v", { desc = "Dividir vertical" })
map("n", "<leader>s", "<C-w>s", { desc = "Dividir horizontal" })
-- map("n", "<leader>q", "<cmd>qa<CR>", { desc = "Salir de todo" })
-- map("n", "<leader>w", "<cmd>w<CR>", { desc = "Guardar archivo" })

-- comentarios (Neovim built-in 0.10+)
map("n", "<leader>/", function()
  vim.fn.feedkeys("gcc", "x")
end, { desc = "Comentar/descomentar línea" })
map("v", "<leader>/", function()
  local esc = vim.api.nvim_replace_termcodes("<ESC>", true, false, true)
  vim.fn.feedkeys(esc .. "gcgv", "xt")
end, { desc = "Comentar/descomentar selección" })

-- seleccionar todo
map({ "n", "i" }, "<C-a>", "<cmd>norm! ggVG<CR>", { desc = "Seleccionar todo" })

-- alternar opciones
map("n", "<leader>u", function()
  vim.o.number = not vim.o.number
  vim.o.relativenumber = not vim.o.relativenumber
end, { desc = "Alternar números de línea" })
map("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Limpiar resaltado" })

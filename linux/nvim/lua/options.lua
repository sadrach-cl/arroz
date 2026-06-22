local o = vim.o
local wo = vim.wo
local bo = vim.bo

o.clipboard = "unnamedplus"
o.mouse = "a"
o.termguicolors = true

o.swapfile = false
o.backup = false
o.undofile = true
o.undodir = vim.fn.stdpath "data" .. "/undo"

o.hlsearch = false
o.incsearch = true
o.ignorecase = true
o.smartcase = true

o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.smartindent = true

o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.splitright = true
o.splitbelow = true

o.timeoutlen = 300

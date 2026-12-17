local opt = vim.opt

-- Line numbers & UI
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.scrolloff = 8
opt.wrap = false

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- Splits & Clipboard
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus" -- Sync with macOS clipboard

-- Performance & Persistence
opt.updatetime = 250
opt.undofile = true
opt.swapfile = false

-- Native 0.12+ Autocompletion Menu Behavior
opt.completeopt = { "menuone", "noselect", "fuzzy", "popup" }

-- Set leader key before loading anything else
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core settings, keymaps, and LSP
require("config.options")
require("config.keymaps")
require("config.lsp")

-- Plugins (managed via built-in vim.pack)
require("plugins")

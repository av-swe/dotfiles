-- Install all plugins cleanly via built-in vim.pack
vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/nvim-mini/mini.icons",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim"
})

-- Load theme first
vim.cmd.colorscheme("tokyonight-night")

-- Load plugin configurations
require("plugins.navigation")
require("plugins.editor")

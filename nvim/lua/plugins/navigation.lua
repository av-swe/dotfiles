require("mini.icons").setup()

-- Oil: Edit filesystem like a buffer
require("oil").setup({
  view_options = { show_hidden = true },
})
vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })

-- Flash: Jump anywhere on screen in 2-3 keystrokes
require("flash").setup()
vim.keymap.set({ "n", "x", "o" }, "s", function()
  require("flash").jump()
end, { desc = "Flash jump" })

-- fzf-lua: Fast file, grep, and symbol lookup for huge repos
local fzf = require("fzf-lua")
fzf.setup({
  "fzf-native",
  winopts = { preview = { default = "bat" } },
})

local map = vim.keymap.set
map("n", "<leader>ff", fzf.files, { desc = "Find files" })
map("n", "<leader>fg", fzf.live_grep_glob, { desc = "Live grep (supports -- *.ext)" })
map("n", "<leader>fw", fzf.grep_cword, { desc = "Grep word under cursor" })
map("n", "<leader>fb", fzf.buffers, { desc = "Open buffers" })
map("n", "<leader>fr", fzf.oldfiles, { desc = "Recent files" })
map("n", "<leader>fs", fzf.lsp_document_symbols, { desc = "Document symbols" })
map("n", "<leader>fS", fzf.lsp_workspace_symbols, { desc = "Workspace symbols" })

-- Route LSP definitions & references through fzf-lua for instant previews
map("n", "gd", fzf.lsp_definitions, { desc = "Go to definition" })
map("n", "gr", fzf.lsp_references, { desc = "Find references" })
map("n", "gi", fzf.lsp_implementations, { desc = "Go to implementation" })

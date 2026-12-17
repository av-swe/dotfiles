-- Treesitter (main branch rewrite for Neovim 0.12+)
local ts = require("nvim-treesitter")

-- Install base parsers automatically if missing
ts.install({ "lua", "vim", "vimdoc", "query", "markdown", "bash", "json", "yaml" })

-- Enable built-in Treesitter highlighting & indentation for any installed parser
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Render Markdown: Rich inline formatting for headings, tables, code blocks, and checkboxes
require("render-markdown").setup()

-- Gitsigns: Inline git diff markers & hunk navigation
require("gitsigns").setup({
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
    end

    map("]c", function() gs.nav_hunk("next") end, "Next git hunk")
    map("[c", function() gs.nav_hunk("prev") end, "Previous git hunk")
    map("<leader>gp", gs.preview_hunk, "Preview git hunk")
    map("<leader>gb", gs.blame_line, "Blame current line")
  end,
})

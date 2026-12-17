# Neovim Quick Reference & Keymaps

* **Leader Key:** `<Space>`
* **Config Location:** `~/.config/nvim/`

---

## 1. File Explorer (`oil.nvim`)
`oil.nvim` lets you browse and edit directories just like a normal text buffer.

| Shortcut | Action |
| :--- | :--- |
| `-` | Open parent directory of current file |
| `<Enter>` | Open file or enter directory under cursor |
| `-` *(inside Oil)* | Go up one directory level |
| `g.` | Toggle hidden files (`.env`, `.git`, etc.) |
| `g?` | Show all Oil built-in keymaps |

### Editing Files in Oil
1. Press `-` to open the directory.
2. **Create file:** Type a new filename on a new line (`o` -> `newfile.lua`). Add a trailing `/
3. **Rename file:** Edit the filename text directly (`cw`).
4. **Delete file:** Delete the line (`dd`).
5. **Apply changes:** Save the buffer (`:w`) and confirm when prompted.

---

## 2. Fast Search & Huge Repo Lookup (`fzf-lua`)

| Shortcut | Action |
| :--- | :--- |
| `<Space>ff` | Find files by name across the project |
| `<Space>fg` | Live grep text across the entire repo |
| `<Space>fw` | Grep the exact word under your cursor |
| `<Space>fb` | Switch between currently open buffers |
| `<Space>fr` | Search recently opened files |
| `<Space>fs` | Search symbols (functions/variables) in current file |
| `<Space>fS` | Search symbols across the entire workspace |

### Pro-Tips Inside `fzf-lua`
* **Filter `live_grep` (`<Space>fg`) by file type:** Type `search_term -- *.lua` to search only
* **Open in splits:** Press `Ctrl-V` (vertical split), `Ctrl-S` (horizontal split), or `Ctrl-T`
* **Scroll preview window:** `Shift-Down` / `Shift-Up`.

---

## 3. On-Screen Motion (`flash.nvim`)

| Shortcut | Action |
| :--- | :--- |
| `s` + *2 chars* | Jump directly to any visible word on screen |

### How to Use `flash.nvim`
1. In Normal, Visual, or Operator mode (e.g., `d` or `y`), press `s`.
2. Type the first 1-2 letters of the target word you see on screen.
3. Highlighted jump labels appear next to matches—press that label letter to teleport your curso

---

<!-- SECTION 4 (LSP) HEADER + TABLE TOP NOT VISIBLE IN PHOTOS -->
| `gd` | Go to definition (opens in `fzf-lua` if multiple matches) |
| `gr` | Find all references across repo (with live preview) |
| `gi` | Go to implementation |
| `K` | Show hover documentation popup |
| `<Space>rn` | Rename symbol across project |
| `<Space>ca` | Show LSP code actions / quick fixes |
| `<Space>lf` | Format current buffer |
| `<Space>d` | Show full diagnostic error message for current line |

### Native Autocompletion (`0.12+`)
* Autocomplete triggers automatically as you type.
* `Ctrl-N` / `Ctrl-P` — Next / Previous completion item.
* `Ctrl-Y` — Accept selected completion item.
* `Ctrl-E` — Dismiss completion popup.

---

## 5. Git Integration (`gitsigns.nvim`)

| Shortcut | Action |
| :--- | :--- |
| `]c` | Jump to next modified git hunk |
| `[c` | Jump to previous modified git hunk |
| `<Space>gp` | Preview git diff hunk inline |
| `<Space>gb` | Show git blame info for current line |

---

## 6. Markdown Rendering (`render-markdown.nvim`)
Automatically formats headings, tables, code blocks, callouts, and checkboxes inside `.md` buffers. Moving your cursor o

| Command | Action |
| :--- | :--- |
| `:RenderMarkdown toggle` | Toggle rich Markdown rendering on or off |
| `:RenderMarkdown expand` | Temporarily expand/anti-conceal more lines around cursor |

---

## 7. Windows, Buffers & Core Editing

### Splits & Windows
| Shortcut | Action |
| :--- | :--- |
| `Ctrl-H` / `Ctrl-J` / `Ctrl-K` / `Ctrl-L` | Move focus Left / Down / Up / Right between splits |
| `:vsp` / `:sp` | Open vertical / horizontal split |
| `Ctrl-W` + `q` | Close current split |

### Buffers & Movement
| Shortcut | Action |
| :--- | :--- |
| `Shift-H` / `Shift-L` | Previous / Next open buffer |
| `<Space>bd` | Close current buffer |
| `Ctrl-D` / `Ctrl-U` | Scroll half-page down / up (keeps cursor centered) |
| `Shift-J` / `Shift-K` *(Visual mode)* | Move selected lines down / up |

---

## 8. Plugin & Parser Maintenance

| Command | Action |
| :--- | :--- |
| `:lua vim.pack.update()` | Update all installed plugins (`:w` in the diff buffer to confirm) |
| `:TSUpdate` | Update compiled Treesitter syntax parsers |
| `:TSInstall <lang>` | Install Treesitter parser for a new language (e.g., `:TSInstall python`) |
| `:checkhealth` | Diagnose missing binaries or plugin issues (`q` to close) |

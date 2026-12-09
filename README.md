# Neovim 0.12 Configuration (`tolaxd`)

A modular Neovim **0.12+** configuration built on native features — **`vim.pack`**, **`vim._core.ui2`**, and **`vim.lsp.config` / `vim.lsp.enable`** — adapted from [Sin-cy/nvim-pack](https://github.com/Sin-cy/nvim-pack) and tailored for **JavaScript/TypeScript, Rust, C/C++, HTML/CSS**, and **Lua**.

## Highlights

- **Native Plugin Manager (`vim.pack`)** — Zero external plugin-manager bootstrap, tracked in `nvim-pack-lock.json`, with custom `:PackAdd`, `:PackUpdate`, `:PackDel`, and `:PackCheck` commands.
- **Neovim 0.12 Experimental UI (`vim._core.ui2`)** — Modern built-in cmdline, pager, dialog, and message UI enabled on startup.
- **Native LSP API (`vim.lsp.config` / `vim.lsp.enable`)** — Explicit server enablement with Mason for automatic binary installation and `blink.cmp` + `LuaSnip` completion.
- **Fast Search & File Navigation** — `fff` (Rust-backed fuzzy file & grep picker), `snacks.nvim`, `telescope.nvim`, `oil.nvim`, and `mini.files`.
- **Multi-Theme Ready** — 8 preconfigured colorschemes (default: transparent **`tokyonight-night`**) with live preview and persistence to `lua/current-theme.lua`.

---

## Requirements

- **Neovim** `>= 0.12`
- **Core CLI tools**: `git`, `ripgrep` (`rg`), `fd`, `fzf`, `gcc`, `make`, `curl`, `unzip`, `node` / `npm`, `tree-sitter` CLI
- **Rust toolchain**: `rust-analyzer` and `rustfmt` on `PATH` (used directly from system/cargo)
- **Nerd Font** (e.g., *JetBrainsMono Nerd Font*) for icons
- **Optional**:
  - `lazygit` — for `<leader>lg` / `<leader>gl` (`Snacks.lazygit`)
  - `imagemagick` (`magick`) — for inline markdown image rendering via `snacks.nvim`

---

## Installation

1. Clone or place this repository in `~/.config/nvim`.
2. Start Neovim (`nvim`):
   - `vim.pack` automatically downloads all 43 plugins (`confirm = false`), downloads/builds the `fff` native library, and triggers `:TSUpdate`.
   - `mason.nvim` installs the configured LSP servers and formatters.
3. Verify the setup anytime with:
   ```vim
   :checkhealth vim.pack vim.lsp nvim-treesitter blink.cmp mason fff
   ```

---

## Directory Structure

```text
~/.config/nvim/
├── init.lua                        # Entry point: UI2 setup + core, pack, commands, theme
├── .luarc.json                     # LuaLS workspace config for Neovim API & vim.pack plugins
├── nvim-pack-lock.json             # vim.pack lockfile (commit to pin plugin revisions)
├── after/
│   └── ftplugin/
│       ├── lua.lua                 # 4-space indentation
│       ├── markdown.lua            # Lists, checkboxes, headings, task helpers & colors
│       ├── python.lua              # 4-space indentation
│       └── typescriptreact.lua     # 2-space indentation
└── lua/
    ├── current-theme.lua           # Persisted colorscheme (loaded on startup)
    └── tolaxd/
        ├── commands.lua            # :PackAdd, :PackUpdate, :PackDel, :PackCheck
        ├── pack.lua                # vim.pack.add() specs + plugin module loader
        ├── core/
        │   ├── init.lua            # Loads options and keymaps
        │   ├── options.lua         # Editor options & yank highlight autocmd
        │   └── keymaps.lua         # Global editing, window, tab & utility keymaps
        └── plugins/
            ├── lsp/
            │   ├── mason.lua       # Mason, mason-lspconfig & mason-tool-installer
            │   └── lspconfig.lua   # Diagnostics, LSP keymaps, server configs & enable list
            ├── auto-pairs.lua      # nvim-autopairs + blink.cmp accept hook
            ├── blink.lua           # blink.cmp + LuaSnip + friendly-snippets
            ├── colorizer.lua       # Inline color previews (CSS/Tailwind/hex)
            ├── colorscheme.lua     # Theme configs (tokyonight, catppuccin, kanagawa, etc.)
            ├── comment.lua         # Comment.nvim + ts-context-commentstring
            ├── emmet.lua           # nvim-emmet wrap abbreviation keymap
            ├── fff.lua             # fff fuzzy file finder & live grep
            ├── formatting.lua      # conform.nvim formatters & manual format keymap
            ├── gitstuff.lua        # vim-fugitive, gitsigns & git-worktree
            ├── lazydev.lua         # LuaLS Neovim runtime/plugin type definitions
            ├── lualine.lua         # Custom statusline theme & layout
            ├── mini.lua            # mini.files, surround, trailspace, splitjoin, notify
            ├── nvim-ufo.lua        # Treesitter/indent code folding
            ├── oil.lua             # Buffer-based file explorer
            ├── pack-hooks.lua      # PackChanged hooks (fff binary & :TSUpdate)
            ├── render-markdown.lua # Pretty markdown rendering in Neovim
            ├── snacks.lua          # Snacks picker, lazygit, bufdelete, rename, quickfile
            ├── telescope.lua       # Telescope oldfiles, cWORD grep & theme persistence
            ├── todo-comments.lua   # Highlight & jump between TODO/FIXME/NOTE tags
            ├── treesitter.lua      # nvim-treesitter (main) parsers, indent & autotag
            └── trouble.lua         # Diagnostics, quickfix, loclist & TODO panels
```

---

## Language & Tooling Support

### LSP Servers
| Language | Server | Source |
|---|---|---|
| JavaScript / TypeScript / JSX / TSX | `ts_ls`, `tailwindcss`, `emmet_language_server` | Mason |
| HTML / CSS / SCSS / Less | `html`, `cssls`, `tailwindcss`, `emmet_language_server` | Mason |
| C / C++ | `clangd` (`--background-index --clang-tidy`) | Mason |
| Rust | `rust_analyzer` (Clippy check, procMacro, allFeatures) | System (`~/.cargo/bin`) |
| Lua | `lua_ls` (+ `lazydev.nvim`) | Mason |

### Formatting (`conform.nvim`)
Formatting is triggered manually (`<leader>mp` via Conform with LSP fallback, or `<leader>f` via LSP directly; format-on-save is disabled by default in `lua/tolaxd/plugins/formatting.lua`).

| Filetype | Formatter |
|---|---|
| `javascript`, `typescript`, `javascriptreact`, `typescriptreact`, `css`, `json` | `biome-check` |
| `html`, `svelte`, `yaml`, `graphql`, `liquid` | `prettier` |
| `lua` | `stylua` |
| `rust` | `rustfmt` |
| `c`, `cpp` | LSP fallback (`clangd`) |

### Treesitter Parsers
`json`, `javascript`, `typescript`, `tsx`, `yaml`, `html`, `css`, `markdown`, `markdown_inline`, `bash`, `lua`, `vim`, `vimdoc`, `query`, `toml`, `gitignore`, `dockerfile`, `c`, `cpp`, `rust`, `ron` (plus `nvim-ts-autotag` for HTML/JSX/TSX).

---

## Plugins (43)

| Category | Plugins |
|---|---|
| **Core & Libraries** | `plenary.nvim`, `lazydev.nvim`, `promise-async`, `nvim-web-devicons` |
| **LSP & Tooling** | `nvim-lspconfig`, `mason.nvim`, `mason-lspconfig.nvim`, `mason-tool-installer.nvim`, `conform.nvim` |
| **Completion & Snippets** | `blink.cmp` (`v1.10.2`), `LuaSnip` (`v2.4.1`), `friendly-snippets` |
| **Syntax & Editing** | `nvim-treesitter` (`main`), `nvim-ts-autotag`, `nvim-autopairs`, `Comment.nvim`, `nvim-ts-context-commentstring`, `nvim-emmet`, `nvim-ufo`, `nvim-colorizer.lua`, `render-markdown.nvim`, `undotree`, `mini.nvim` |
| **Navigation & Pickers** | `fff`, `snacks.nvim`, `telescope.nvim`, `telescope-themes`, `oil.nvim` |
| **Git** | `vim-fugitive`, `gitsigns.nvim`, `git-worktree.nvim`, `lazygit.nvim` |
| **Diagnostics & UI** | `lualine.nvim`, `trouble.nvim`, `todo-comments.nvim` |
| **Colorschemes** | `tokyonight.nvim`, `catppuccin/nvim`, `rose-pine/neovim`, `gruvbox.nvim`, `kanagawa.nvim`, `solarized-osaka.nvim`, `monokai-pro.nvim`, `vim-moonfly-colors` |

---

## Custom Commands

| Command | Description |
|---|---|
| `:PackAdd <url...>` | Add plugins via `vim.pack.add()` |
| `:PackUpdate [names...]` | Update all plugins or specific plugins via `vim.pack.update()` |
| `:PackDel <names...>` | Delete plugins from disk via `vim.pack.del()` |
| `:PackCheck` | List inactive plugins on disk and prompt to delete them |

---

## Keymaps

Leader key: `<Space>`

### General & Editing
| Mode | Key | Action |
|---|---|---|
| `n` | `<leader>re` | Restart Neovim (`:restart`) |
| `n` | `<leader><leader>` | Source current file (`:so`) |
| `i` | `<C-c>` | Exit insert mode (`<Esc>`) |
| `n` | `<C-c>` | Clear search highlight |
| `n` | `<C-d>` / `<C-u>` | Scroll half-page down / up (centered) |
| `n` | `n` / `N` | Next / previous search match (centered & unfold) |
| `n` | `J` | Join lines keeping cursor in place |
| `v` | `J` / `K` | Move selected lines down / up |
| `v` | `<` / `>` | Indent selection and keep visual highlight |
| `x` | `<leader>p` | Paste over selection without overwriting register |
| `v` | `p` | Paste without overwriting register |
| `n` / `v` | `<leader>d` | Delete to black-hole register |
| `n` | `x` | Delete character to black-hole register |
| `n` | `<leader>Y` | Yank to system clipboard |
| `n` | `<leader>s` | Global search & replace word under cursor |
| `n` | `<leader>X` | Make current file executable (`chmod +x %`) |
| `n` | `<leader>fp` | Copy current file path (`~`-relative) to clipboard |
| `n` | `<leader>u` | Toggle Undotree |
| `n` | `<leader>cw` | Trim trailing whitespace (`mini.trailspace`) |
| `n` | `<leader>rN` | Rename current file (`Snacks.rename`) |
| `n` | `<leader>dB` | Delete / close current buffer (`Snacks.bufdelete`) |

### Windows, Splits & Tabs
| Mode | Key | Action |
|---|---|---|
| `n` | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move focus left / down / up / right |
| `n` | `<leader>sv` / `<leader>sh` | Split window vertically / horizontally |
| `n` | `<leader>se` / `<leader>sx` | Equalize splits / close current split |
| `n` | `<leader>to` / `<leader>tx` | Open new tab / close current tab |
| `n` | `<leader>tn` / `<leader>tp` | Next tab / previous tab |
| `n` | `<leader>tf` | Open current buffer in a new tab |

### File Explorers
| Mode | Key | Action |
|---|---|---|
| `n` | `-` | Open parent directory in `oil.nvim` |
| `n` | `<leader>-` | Toggle `oil.nvim` floating window |
| `n` | `<leader>ee` | Toggle `mini.files` explorer |
| `n` | `<leader>ef` | Open `mini.files` at current file |

### Search & Pickers (`fff`, `Snacks`, `Telescope`)
| Mode | Key | Action |
|---|---|---|
| `n` | `<leader>pf` | Find files (`fff`) |
| `n` | `<leader>ps` | Live fuzzy grep (`fff`) |
| `n` | `<leader>pgf` | Find files in Git root (`fff`) |
| `n` | `<leader>pcf` | Find files in Neovim config (`fff`) |
| `n` | `<leader>pr` | Recent files (`Telescope oldfiles`) |
| `n` / `x` | `<leader>pws` | Grep word or visual selection (`Snacks`) |
| `n` | `<leader>pWs` | Grep `<cWORD>` under cursor (`Telescope`) |
| `n` | `<leader>pk` | Search keymaps (`Snacks`) |
| `n` | `<leader>vh` | Search help pages (`Snacks`) |
| `n` | `<leader>pt` | Search all TODO comments (`Snacks`) |
| `n` | `<leader>pT` | Search `TODO`/`FIXME`/`FORGETNOT` (`Snacks`) |
| `n` | `<leader>th` | Pick colorscheme (`Snacks`) |
| `n` | `<leader>ths` | Switch & persist colorscheme (`Telescope themes`) |

### LSP, Formatting & Diagnostics
| Mode | Key | Action |
|---|---|---|
| `n` | `gd` | Show definitions (`Telescope`) |
| `n` | `gD` | Go to declaration |
| `n` | `gR` | Show references (`Telescope`) |
| `n` | `gi` | Show implementations (`Telescope`) |
| `n` | `gt` | Show type definitions (`Telescope`) |
| `n` | `K` | Hover documentation |
| `i` | `<C-h>` | Signature help |
| `n` / `v` | `<leader>vca` | Code actions |
| `n` | `<leader>rn` | Rename symbol |
| `n` | `<leader>rs` | Restart LSP (`:lsp restart`) |
| `n` | `<leader>d` | Open line diagnostic float |
| `n` | `<leader>D` | Buffer diagnostics (`Telescope`) |
| `n` | `<leader>lx` | Toggle inline diagnostic virtual text |
| `n` / `v` | `<leader>mp` | Format file or selection (`conform.nvim` + LSP fallback) |
| `n` | `<leader>f` | Format buffer via LSP |
| `n` / `v` | `<leader>xe` | Emmet wrap with abbreviation |
| `n` | `<leader>xw` | Toggle Trouble workspace diagnostics |
| `n` | `<leader>xd` | Toggle Trouble buffer diagnostics |
| `n` | `<leader>xq` | Toggle Trouble quickfix list |
| `n` | `<leader>xl` | Toggle Trouble location list |
| `n` | `<leader>xt` | Toggle Trouble TODO list |

### Git (`gitsigns`, `fugitive`, `git-worktree`, `Snacks`)
| Mode | Key | Action |
|---|---|---|
| `n` | `<leader>gg` | Open Fugitive in fullscreen tab (`<leader>P` push, `<leader>p` pull `--rebase`, `<leader>t` push `-u origin`) |
| `n` | `<leader>lg` / `<leader>gl` | Open Lazygit / Lazygit log (`Snacks`, requires `lazygit`) |
| `n` | `<leader>gbr` | Pick & switch Git branches (`Snacks`) |
| `n` | `<leader>wl` / `<leader>wc` | List / create Git worktrees (`Telescope`) |
| `n` | `]h` / `[h` | Next / previous Git hunk |
| `n` / `v` | `<leader>gs` / `<leader>gr` | Stage / reset hunk |
| `n` | `<leader>gS` / `<leader>gR` | Stage / reset entire buffer |
| `n` | `<leader>gu` | Undo stage hunk |
| `n` | `<leader>gp` | Preview hunk |
| `n` | `<leader>gbl` / `<leader>gB` | Full blame line / toggle inline blame |
| `n` | `<leader>gd` / `<leader>gD` | Diff this / diff against `~` |
| `o` / `x` | `ih` | Select Git hunk text object |

### Completion (`blink.cmp` default preset)
| Mode | Key | Action |
|---|---|---|
| `i` | `<C-space>` | Show completion menu / toggle docs |
| `i` | `<C-n>` / `<C-p>` | Next / previous item |
| `i` | `<C-y>` | Accept selected completion |
| `i` | `<C-e>` | Hide completion menu |
| `i` | `<C-b>` / `<C-f>` | Scroll documentation up / down |
| `i` | `<Tab>` / `<S-Tab>` | Jump forward / backward in snippet placeholders |

### Folding, Surround, Comments, Split/Join & Todos
| Mode | Key | Action |
|---|---|---|
| `n` | `zR` / `zM` / `za` | Open all folds / close all folds / toggle fold (`nvim-ufo`) |
| `n` / `v` | `gc` / `gb` | Toggle linewise / blockwise comment (`Comment.nvim`) |
| `n` | `sa` / `ds` / `ca` | Add / delete / replace surrounding (`mini.surround`) |
| `n` / `x` | `sj` / `sk` | Join / split arguments (`mini.splitjoin`) |
| `n` | `]t` / `[t` | Next / previous TODO comment (`todo-comments`) |

### Markdown Helpers (buffer-local in `.md` files)
| Mode | Key | Action |
|---|---|---|
| `n` / `v` | `tn` / `tb` / `tc` / `tt` / `tl` | Toggle numbered list / bullet / checkbox / task state / smart list |
| `n` | `<leader>tc` / `<leader>tu` | Mark all tasks done / undone in buffer |
| `n` | `<leader>h1` – `<leader>h6` | Toggle heading levels H1–H6 |

---

## Colorschemes

The active colorscheme is stored in [`lua/current-theme.lua`](lua/current-theme.lua) (default: `tokyonight-night`).

- Press `<leader>th` to preview colorschemes temporarily with Snacks.
- Press `<leader>ths` (`:Telescope themes`) to preview and **persist** your selected theme to `lua/current-theme.lua`.

---

## Credits

Adapted from [Sin-cy/nvim-pack](https://github.com/Sin-cy/nvim-pack).

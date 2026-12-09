-- lua/tolaxd/pack.lua
-- native 0.12 vimpack plugin manager

-- early pack hooks
require("tolaxd.plugins.pack-hooks")

-- Plugins
vim.pack.add({
    -- Core
    { src = "https://github.com/nvim-lua/plenary.nvim" }, --enabled (used by telescope & git_worktree.nvim)
    { src = "https://github.com/folke/lazydev.nvim" }, --enabled

    -- Plugins
    { src = "https://github.com/dmtrKovalenko/fff" }, --enabled
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/bluz71/vim-moonfly-colors" },

    -- all telescope
    { src = "https://github.com/nvim-telescope/telescope.nvim" },--enabled
    { src = "https://github.com/andrew-george/telescope-themes" }, --enabled

    { src = "https://github.com/windwp/nvim-autopairs" }, --enabled

    { src = "https://github.com/stevearc/oil.nvim" }, --enabled

    { src = "https://github.com/olrtg/nvim-emmet" }, --enabled

    -- folding
    { src = "https://github.com/kevinhwang91/nvim-ufo" }, --enabled
    { src = "https://github.com/kevinhwang91/promise-async" }, --nvim-ufo dependency

    { src = "https://github.com/stevearc/conform.nvim" },

    -- { src = "https://github.com/ThePrimeagen/harpoon", branch = "harpoon2" }, -- disabled: currently broken with builtin vimpack
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" }, --enabled

    { src = "https://github.com/folke/todo-comments.nvim" }, --enabled
    { src = "https://github.com/folke/trouble.nvim" }, --enabled

    { src = "https://github.com/mbbill/undotree" },--enabled

    { src = "https://github.com/folke/snacks.nvim" }, --enabled
    { src = "https://github.com/echasnovski/mini.nvim" }, --enabled

    { src = "https://github.com/JoosepAlviste/nvim-ts-context-commentstring" }, -- enabled
    { src = "https://github.com/numToStr/Comment.nvim" }, --enabled

    -- git
    { src = "https://github.com/ThePrimeagen/git-worktree.nvim" }, --enabled
    { src = "https://github.com/lewis6991/gitsigns.nvim" }, --enabled
    { src = "https://github.com/tpope/vim-fugitive" }, --enabled
    { src = "https://github.com/kdheepak/lazygit.nvim" }, --enabled

    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" }, --enabled
    { src = "https://github.com/windwp/nvim-ts-autotag" }, --enabled


    -- blink completions
    { src = "https://github.com/saghen/blink.cmp", version = "v1.10.2" },
    -- completions cmp
    -- { src = "https://github.com/hrsh7th/nvim-cmp" }, --enabled
    -- completions dependency
    -- { src = "https://github.com/hrsh7th/cmp-nvim-lsp" },
    -- { src = "https://github.com/hrsh7th/cmp-buffer" },
    -- { src = "https://github.com/hrsh7th/cmp-path" },
    -- { src = "https://github.com/hrsh7th/cmp-cmdline" },
    -- { src = "https://github.com/f3fora/cmp-spell" },
    -- { src = "https://github.com/saadparwaiz1/cmp_luasnip" },
    -- { src = "https://github.com/onsails/lspkind.nvim" },
    { src = "https://github.com/L3MON4D3/LuaSnip", version = "v2.4.1" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },

    -- LSP stack
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
    { src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },

    { src = "https://github.com/NvChad/nvim-colorizer.lua" }, --enabled

    -- icons
    { src = "https://github.com/nvim-tree/nvim-web-devicons" }, --enabled

    -- colorschemes
    { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
    { src = "https://github.com/ellisonleao/gruvbox.nvim", name = "gruvbox" },
    { src = "https://github.com/rebelot/kanagawa.nvim", name = "kanagawa" },
    { src = "https://github.com/craftzdog/solarized-osaka.nvim" },
    { src = "https://github.com/folke/tokyonight.nvim" },
    { src = "https://github.com/loctvl842/monokai-pro.nvim" },
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin-nvim" },
}, { confirm = false })

-- NOTE: Call plugins
-- This can be moved to init.lua @ tolaxd/plugins/

-- Core & Foundations
require("tolaxd.plugins.lazydev")

-- Syntax & Highlighting
require("tolaxd.plugins.treesitter")

-- Theme & Colors
require("tolaxd.plugins.colorscheme")

-- UI & Others
require("tolaxd.plugins.mini")
require("tolaxd.plugins.snacks")

-- File Management
require("tolaxd.plugins.oil")
require("tolaxd.plugins.fff")
require("tolaxd.plugins.telescope")

-- Editing Helpers
-- require("tolaxd.plugins.harpoon")
require("tolaxd.plugins.formatting")
require("tolaxd.plugins.nvim-ufo")
require("tolaxd.plugins.auto-pairs")
require("tolaxd.plugins.comment")
require("tolaxd.plugins.colorizer")
require("tolaxd.plugins.render-markdown")
require("tolaxd.plugins.emmet")
require("tolaxd.plugins.lualine")

-- Git
require("tolaxd.plugins.gitstuff")

-- Completion
require("tolaxd.plugins.blink")

-- LSP Stack
require("tolaxd.plugins.lsp.mason") -- mason has to load before lspconfig
require("tolaxd.plugins.lsp.lspconfig")

-- Diagnostics & Notes
require("tolaxd.plugins.trouble")
require("tolaxd.plugins.todo-comments")

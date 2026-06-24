local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- 1. Core utilities
    { 'tpope/vim-sensible' },
    { 'tpope/vim-commentary' },
    { 'windwp/nvim-autopairs', config = true },

    -- 2. Workspace & Navigation
    { 'taku25/vscode-workspace.nvim' },
    { 'nvim-lua/plenary.nvim' },
    { 'MunifTanjim/nui.nvim' },
    { 'nvim-tree/nvim-web-devicons' },
    { 
      'nvim-neo-tree/neo-tree.nvim', 
      branch = 'v3.x',
      dependencies = { 'nvim-lua/plenary.nvim', 'nvim-tree/nvim-web-devicons', 'MunifTanjim/nui.nvim' }
    },

    -- 3. Telescope & Searching
    {
      'nvim-telescope/telescope.nvim',
      tag = '0.1.8',
      dependencies = { 'nvim-lua/plenary.nvim' }
    },
    { 
      'nvim-telescope/telescope-fzf-native.nvim', 
      build = 'make' 
    },
    { 'nvim-telescope/telescope-project.nvim' },

    -- 4. UI & Aesthetics
    { 'MeanderingProgrammer/render-markdown.nvim' },
    { 'nickkadutskyi/jb.nvim' },
    { 'ellisonleao/gruvbox.nvim', priority = 1000, config = true },
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    { 'MunifTanjim/nougat.nvim' },
    { 'lewis6991/gitsigns.nvim', config = true },
    { 
        "epwalsh/pomo.nvim",
          version = "*", -- Recommended to keep tracking stable releases
          event = "VeryLazy", -- Wakes up cleanly right after baseline startup completes
          dependencies = {
            "rcarriga/nvim-notify",
          },
          opts = {
            -- Override any default notification configurations here
            update_interval = 1000,
          },
          config = function(_, opts)
            -- Initialize pomo config
            require("pomo").setup(opts)
            
            -- Force nvim-notify to take over your global system notifications
            vim.notify = require("notify")
          end,   
      },

    -- 5. LSP & Completion
    { 'neovim/nvim-lspconfig' },
    { 
      'saghen/blink.cmp', 
      version = '*',
      opts = {
        keymap = { preset = 'super-tab' },
        appearance = { use_nvim_cmp_as_default = true },
        completion = {
          ghost_text = { enabled = true },
          accept = { auto_brackets = { enabled = true } },
        },
        sources = {
          default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
        signature = { enabled = true },
      }
    },
    { 'rafamadriz/friendly-snippets' },
    { 'williamboman/mason.nvim', config = true },
    { 'williamboman/mason-lspconfig.nvim' },

    -- 6. AI Agentic
    { 'carlos-algms/agentic.nvim' },

    -- 7. NEW: Debugger (DAP)
    { 'mfussenegger/nvim-dap' },
    { 
      'rcarriga/nvim-dap-ui', 
      dependencies = { 'mfussenegger/nvim-dap', 'nvim-neotest/nvim-nio' },
      config = true
    },
    { 'mfussenegger/nvim-dap-python' },

    -- 8. NEW: Floating Terminal for Claude Code
    { 'akinsho/toggleterm.nvim', version = "*", config = true },
  },
  install = { colorscheme = { "catppuccin", "gruvbox" } },
  checker = { enabled = false },
})

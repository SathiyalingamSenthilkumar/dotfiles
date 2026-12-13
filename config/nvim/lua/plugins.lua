local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable', -- latest stable release
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

local status_ok, lazy = pcall(require, 'lazy')
if not status_ok then
  print('Lazy does not load!')
end

local plugins = {
  -- common stuff
  { 'nvim-tree/nvim-web-devicons' },

  -- Colorschemes
  { 'ellisonleao/gruvbox.nvim' },

  { 'catppuccin/nvim', name = 'catppuccin' },

  { 'rebelot/kanagawa.nvim' },

  { 'folke/tokyonight.nvim' },

  -- Color highlighter
  { 'catgoose/nvim-colorizer.lua' },

  -- Bufferline
  { 'akinsho/bufferline.nvim' },

  -- Lualine
  { 'nvim-lualine/lualine.nvim' },

  -- File explorer
  { 'nvim-tree/nvim-tree.lua' },

  -- GIT
  { 'lewis6991/gitsigns.nvim' },
  { 'kdheepak/lazygit.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' }
  },
  { 'esmuellert/codediff.nvim' },

  -- Navigation
  { 'smoka7/hop.nvim' },

  --Telescope (requires BurntSushi/ripgrep for live_grep to work)
  { 'nvim-telescope/telescope.nvim',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-live-grep-args.nvim',
    }
  },

  -- Treesitter
  { 'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
  },
  { 'nvim-treesitter/nvim-treesitter-context' },
  { 'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    lazy = false,
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
  },

  -- LSP
  { 'neovim/nvim-lspconfig' },
  { 'nvimdev/lspsaga.nvim' },

  -- LSP Installer
  { 'mason-org/mason.nvim' },
  { 'mason-org/mason-lspconfig.nvim' },

  -- LSP progress and Notifications
  { 'j-hui/fidget.nvim' },

  -- Autocomplete
  { 'saghen/blink.cmp',
    version = '1.*',
  },

  -- Autopairs (To automatically open and close brackets)
  { 'windwp/nvim-autopairs' },

  -- Markdown preview in the browser
  { 'brianhuster/live-preview.nvim',
    dependencies = { 'nvim-telescope/telescope.nvim' },
  },

  -- Indend line
  { 'lukas-reineke/indent-blankline.nvim' },

  -- AI Tools
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "github/copilot.vim" }, -- or zbirenbaum/copilot.lua
    },
  },
}

return lazy.setup(plugins)

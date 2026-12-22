-- The following repository has some good neovim setup:
-- https://github.com/LunarVim/Neovim-from-scratch

local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath "data" .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
  PACKER_BOOTSTRAP = fn.system {
    "git",
    "clone",
    "--depth",
    "1",
    "https://github.com/wbthomason/packer.nvim",
    install_path,
  }
  print "Installing packer close and reopen Neovim ..."
  vim.cmd [[packadd packer.nvim]]
end

-- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd [[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins.lua source <afile> | PackerSync
  augroup end
]]

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, "packer")
if not status_ok then
  return
end

-- Packer use popup window
packer.init {
  display = {
    open_fn = function()
      return require("packer.util").float { border = "rounded" }
    end,
  },
}

return packer.startup(function(use)
  -- Packer and libraries
  use "wbthomason/packer.nvim" -- have packer manage itself
  use "nvim-lua/popup.nvim" -- common lib
  use "nvim-lua/plenary.nvim" -- common lib

  -- colorschemes
  use "lunarvim/colorschemes"
  use "shaunsingh/moonlight.nvim"
  use "folke/tokyonight.nvim"
  use "rebelot/kanagawa.nvim"
  use "Shatur/neovim-ayu"

  -- cmp plugins
  use "hrsh7th/nvim-cmp" -- main completion plugin
  use "hrsh7th/cmp-buffer" -- buffer completions
  use "hrsh7th/cmp-path" -- path completions
  use "hrsh7th/cmp-cmdline" -- cmdline completions
  use "saadparwaiz1/cmp_luasnip" -- snippet completions
  use "hrsh7th/cmp-nvim-lsp"

  -- snippets
  use "L3MON4D3/LuaSnip" -- snippet engine
  use "rafamadriz/friendly-snippets" -- a bunch of snipptes to use

  -- LSP
  use { "neovim/nvim-lspconfig", tag = "v1.0.0" }
  use { "williamboman/mason.nvim", tag = "v1.10.0" }
  use "WhoIsSethDaniel/mason-tool-installer"
  -- use "tamago324/nlsp-settings.nvim"

  -- Python
  use {
    "linux-cultist/venv-selector.nvim",
    -- branch = "main",
    requires = {
      "neovim/nvim-lspconfig",
      "nvim-telescope/telescope.nvim",
      "nvim-lua/plenary.nvim",
    },
    config = function ()
      require("venv-selector").setup({
        settings = {
          options = {
            notify_user_on_venv_activation = true,
          },
        },
      })
    end,
  }

  -- Telescope
  use { "nvim-telescope/telescope.nvim", requires = {{ "nvim-lua/plenary.nvim" }}}
  -- use "nvim-telescope/telescope-media-files.nvim"
  use { "nvim-telescope/telescope-fzf-native.nvim", run = "make" }

  -- Devicons
  use "kyazdani42/nvim-web-devicons"
  use "ryanoasis/vim-devicons"

  -- Treesitter
  use {
    "nvim-treesitter/nvim-treesitter",
    run = ":TSUpdate",
  }

  -- nvim-tree
  use {
    "kyazdani42/nvim-tree.lua",
    -- requires = {
    --   "kyazdani42/nvim-web-devicons"
    -- }
    -- tag = "nightly"
  }

  -- Formatting (requires neovim 0.10+)
  use "stevearc/conform.nvim"

  -- use "lukas-reineke/lsp-format.nvim"

  -- Automatically set up configuration after cloning packer.nvim
  if PACKER_BOOTSTRAP then
    require("packer").sync()
  end
end)

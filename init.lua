-- ==========================================
-- PROJECT NEOVIM | EMBER EDITION
-- Main configuration entry point
-- ==========================================

-- Set the leader key before loading plugins
-- or defining custom keybindings.
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- Plugin manager: lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")
-- Load core configuration modules
require("config.options")
require("config.colors")
require("config.keymaps")
require("config.autocmds")
require("config.lsp")

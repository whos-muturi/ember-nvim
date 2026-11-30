
-- ==========================================
-- PROJECT NEOVIM | EMBER EDITION
-- Core editor options
-- ==========================================

local opt = vim.opt

-- Interface
opt.number = true          -- Show absolute line numbers
opt.relativenumber = true  -- Show relative line numbers
opt.signcolumn = "yes"     -- Reserve space for diagnostic signs
opt.cursorline = true      -- Highlight the current line
opt.wrap = false           -- Don't wrap long lines
opt.termguicolors = true   -- Enable 24-bit terminal colors
opt.showmode = false       -- Hide mode indicator (statusline will handle it)

-- Indentation
opt.tabstop = 4            -- Display a tab as 4 spaces
opt.shiftwidth = 4         -- Indentation width
opt.softtabstop = 4        -- Editing indentation width
opt.expandtab = true       -- Use spaces instead of tab characters
opt.smartindent = true     -- Automatically indent new lines

-- Search
opt.ignorecase = true      -- Ignore case when searching
opt.smartcase = true       -- Respect uppercase search terms
opt.hlsearch = true        -- Highlight search results
opt.incsearch = true       -- Show matches while typing

-- Editing
opt.mouse = "a"            -- Enable mouse support
opt.clipboard = "unnamedplus" -- Use system clipboard
opt.undofile = true        -- Persistent undo history
opt.swapfile = false      -- Disable swap files
opt.backup = false        -- Disable backup files
opt.writebackup = false   -- Disable write backup files
opt.autoread = true       -- Detect external file changes

-- Window behavior
opt.splitright = true      -- Vertical splits open to the right
opt.splitbelow = true      -- Horizontal splits open below
opt.scrolloff = 8          -- Keep 8 lines around the cursor
opt.sidescrolloff = 8      -- Keep horizontal breathing room

-- Completion
opt.completeopt = { "menu", "menuone", "noselect" }

-- Performance and responsiveness
opt.updatetime = 250
opt.timeoutlen = 400

-- File handling
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"
opt.confirm = true


-- ==========================================
-- PROJECT NEOVIM | EMBER EDITION
-- Custom keyboard mappings
-- ==========================================

local map = vim.keymap.set

-- Better navigation in wrapped lines
map("n", "j", "gj", { desc = "Move down visually" })
map("n", "k", "gk", { desc = "Move up visually" })

-- Save and quit
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit all" })

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- ==========================================
-- TELESCOPE | FUZZY FINDER
-- ==========================================

local telescope = require("telescope.builtin")

map("n", "<leader>ff", telescope.find_files, {
    desc = "Find files",
})

map("n", "<leader>fg", telescope.live_grep, {
    desc = "Search project text",
})

map("n", "<leader>fb", telescope.buffers, {
    desc = "Find open buffers",
})

map("n", "<leader>fh", telescope.help_tags, {
    desc = "Search help",
})

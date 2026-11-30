-- ==========================================
-- PROJECT NEOVIM | EMBER EDITION
-- Automatic editor actions
-- ==========================================

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight text briefly after yanking
augroup("EmberYankHighlight", { clear = true })

autocmd("TextYankPost", {
    group = "EmberYankHighlight",
    callback = function()
        vim.highlight.on_yank()
    end,
    desc = "Highlight copied text",
})

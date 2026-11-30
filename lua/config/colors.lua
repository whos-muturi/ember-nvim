
-- ==========================================
-- PROJECT NEOVIM | EMBER EDITION
-- Custom colorscheme
-- ==========================================

-- EMBER color palette
local colors = {
    bg       = "#120c0a",
    bg_dark  = "#100b09",
    bg_light = "#211713",
    surface  = "#302019",

    orange   = "#e85d04",
    amber    = "#f48c06",
    crimson  = "#d62828",

    fg       = "#f3e5d8",
    muted    = "#a99586",
    comment  = "#806d60",

    green    = "#a3be8c",
    blue     = "#81a1c1",
    cyan     = "#88c0d0",
    purple   = "#b48ead",
}

-- Reset existing highlights
vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "ember"

-- Helper for defining highlight groups
local set = vim.api.nvim_set_hl

-- Editor interface
set(0, "Normal",       { fg = colors.fg, bg = colors.bg })
set(0, "NormalFloat",  { fg = colors.fg, bg = colors.bg_dark })
set(0, "FloatBorder",  { fg = colors.orange, bg = colors.bg_dark })
set(0, "CursorLine",   { bg = colors.bg_light })
set(0, "CursorColumn", { bg = colors.bg_light })

set(0, "LineNr",       { fg = colors.comment })
set(0, "CursorLineNr", { fg = colors.amber, bold = true })
set(0, "SignColumn",   { bg = colors.bg })
set(0, "ColorColumn",  { bg = colors.bg_light })

-- Cursor and selection
set(0, "Cursor",       { fg = colors.bg, bg = colors.amber })
set(0, "Visual",       { bg = colors.surface })
set(0, "MatchParen",   { fg = colors.amber, bold = true, underline = true })

-- Search
set(0, "Search",       { fg = colors.bg, bg = colors.amber })
set(0, "IncSearch",    { fg = colors.bg, bg = colors.orange, bold = true })
set(0, "CurSearch",    { fg = colors.bg, bg = colors.orange, bold = true })

-- Syntax highlighting
set(0, "Comment",      { fg = colors.comment, italic = true })
set(0, "Constant",     { fg = colors.purple })
set(0, "String",       { fg = colors.green })
set(0, "Character",    { fg = colors.green })
set(0, "Number",       { fg = colors.amber })
set(0, "Boolean",      { fg = colors.amber, bold = true })
set(0, "Identifier",   { fg = colors.fg })
set(0, "Function",     { fg = colors.orange, bold = true })

set(0, "Statement",    { fg = colors.orange })
set(0, "Conditional",  { fg = colors.orange, bold = true })
set(0, "Repeat",       { fg = colors.orange, bold = true })
set(0, "Operator",     { fg = colors.amber })
set(0, "Keyword",      { fg = colors.orange, bold = true })
set(0, "Exception",    { fg = colors.crimson })

set(0, "Type",         { fg = colors.cyan })
set(0, "StorageClass", { fg = colors.orange })
set(0, "Structure",    { fg = colors.cyan })
set(0, "PreProc",      { fg = colors.purple })
set(0, "Include",      { fg = colors.purple })
set(0, "Macro",        { fg = colors.purple })

set(0, "Special",      { fg = colors.amber })
set(0, "SpecialChar",  { fg = colors.amber })
set(0, "Todo",         { fg = colors.bg, bg = colors.amber, bold = true })
set(0, "Error",        { fg = colors.crimson, bold = true })

-- Popup menu
set(0, "Pmenu",        { fg = colors.fg, bg = colors.bg_light })
set(0, "PmenuSel",     { fg = colors.bg, bg = colors.orange, bold = true })
set(0, "PmenuSbar",    { bg = colors.surface })
set(0, "PmenuThumb",   { bg = colors.amber })

-- Splits and statusline
set(0, "WinSeparator", { fg = colors.surface })
set(0, "StatusLine",   { fg = colors.fg, bg = colors.bg_light })
set(0, "StatusLineNC", { fg = colors.muted, bg = colors.bg_dark })
set(0, "TabLine",      { fg = colors.muted, bg = colors.bg_dark })
set(0, "TabLineSel",   { fg = colors.amber, bg = colors.bg_light, bold = true })

-- Diagnostics
set(0, "DiagnosticError", { fg = colors.crimson })
set(0, "DiagnosticWarn",  { fg = colors.amber })
set(0, "DiagnosticInfo",  { fg = colors.cyan })
set(0, "DiagnosticHint",  { fg = colors.green })

-- Treesitter compatibility
set(0, "@comment",      { link = "Comment" })
set(0, "@string",       { link = "String" })
set(0, "@number",       { link = "Number" })
set(0, "@boolean",      { link = "Boolean" })
set(0, "@function",     { link = "Function" })
set(0, "@keyword",      { link = "Keyword" })
set(0, "@operator",     { link = "Operator" })
set(0, "@type",         { link = "Type" })
set(0, "@variable",     { fg = colors.fg })
set(0, "@constant",    { fg = colors.purple })
set(0, "@property",    { fg = colors.cyan })
set(0, "@parameter",   { fg = colors.amber })
set(0, "@constructor", { fg = colors.cyan })
-- ==========================================
-- BLINK COMPLETION | EMBER
-- ==========================================

set(0, "BlinkCmpMenu", {
    fg = colors.fg,
    bg = colors.bg_dark,
})

set(0, "BlinkCmpMenuBorder", {
    fg = colors.orange,
    bg = colors.bg_dark,
})

set(0, "BlinkCmpMenuSelection", {
    fg = colors.bg,
    bg = colors.orange,
    bold = true,
})

set(0, "BlinkCmpLabel", {
    fg = colors.fg,
})

set(0, "BlinkCmpLabelMatch", {
    fg = colors.amber,
    bold = true,
})

set(0, "BlinkCmpDoc", {
    fg = colors.fg,
    bg = colors.bg_dark,
})

set(0, "BlinkCmpDocBorder", {
    fg = colors.orange,
    bg = colors.bg_dark,
})

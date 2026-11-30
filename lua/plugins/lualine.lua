

local ember_theme = {
    normal = {
        a = { fg = "#120c0a", bg = "#e85d04", gui = "bold" },
        b = { fg = "#f3e5d8", bg = "#302019" },
        c = { fg = "#a99586", bg = "#100b09" },
    },
    insert = {
        a = { fg = "#120c0a", bg = "#a3be8c", gui = "bold" },
    },
    visual = {
        a = { fg = "#120c0a", bg = "#f48c06", gui = "bold" },
    },
    replace = {
        a = { fg = "#f3e5d8", bg = "#d62828", gui = "bold" },
    },
    command = {
        a = { fg = "#120c0a", bg = "#88c0d0", gui = "bold" },
    },
    inactive = {
        a = { fg = "#806d60", bg = "#100b09" },
        b = { fg = "#806d60", bg = "#100b09" },
        c = { fg = "#806d60", bg = "#100b09" },
    },
}

return {
    {
        "nvim-lualine/lualine.nvim",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            require("lualine").setup({
                options = {
                    theme = ember_theme,
                    section_separators = "",
                    component_separators = "│",
                    globalstatus = true,
                },

                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff" },
                    lualine_c = { { "filename", path = 1 } },

                    lualine_x = {
                        "diagnostics",
                        "filetype",
                        "encoding",
                    },

                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
            vim.cmd("redrawstatus")
        end,
    },
}


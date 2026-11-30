
return {
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            require("nvim-tree").setup({
                view = {
                    width = 32,
                    side = "left",
                },

                renderer = {
                    group_empty = true,
                    highlight_git = true,

                    icons = {
                        show = {
                            file = true,
                            folder = true,
                            folder_arrow = true,
                            git = true,
                        },
                    },
                },

                filters = {
                    dotfiles = false,
                },

                git = {
                    enable = true,
                    ignore = false,
                },
            })
        end,
    },
}


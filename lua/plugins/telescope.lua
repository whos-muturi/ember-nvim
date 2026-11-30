return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        config = function()
            require("telescope").setup({
                defaults = {
                    prompt_prefix = " 🔥 ",
                    selection_caret = "➜ ",

                    path_display = { "smart" },

                    sorting_strategy = "ascending",

                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                        },
                        width = 0.90,
                        height = 0.85,
                    },
                },
            })
        end,
    },
}

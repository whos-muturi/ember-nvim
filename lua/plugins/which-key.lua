return {
    {
        "folke/which-key.nvim",

        event = "VeryLazy",

        opts = {
            delay = 300,

            preset = "modern",

            spec = {
                { "<leader>f", group = "Find" },
                { "<leader>w", desc = "Save file" },
                { "<leader>q", desc = "Quit window" },
                { "<leader>Q", desc = "Quit all" },
                { "<leader>e", desc = "Toggle file explorer" },
            },
        },
    },
}

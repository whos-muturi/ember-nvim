
return {
    {
        "saghen/blink.cmp",

        version = "1.*",

        dependencies = {
            "rafamadriz/friendly-snippets",
        },

        opts = {
            -- Completion keyboard controls
            keymap = {
                preset = "default",
            },

            -- Nerd Font support
            appearance = {
                nerd_font_variant = "mono",
            },

            -- Completion menu
           -- EMBER completion menu styling
completion = {
    menu = {
        border = "rounded",
        draw = {
            columns = {
                { "kind_icon" },
                { "label", "label_description", gap = 1 },
            },
        },
    },

    documentation = {
        auto_show = true,
        auto_show_delay_ms = 500,
        window = {
            border = "rounded",
        },
    },

},




            -- Where suggestions come from
            sources = {
                default = {
                    "lsp",
                    "path",
                    "snippets",
                    "buffer",
                },
            },

            -- Fuzzy matching
            fuzzy = {
                implementation = "prefer_rust_with_warning",
            },
        },
    },
}

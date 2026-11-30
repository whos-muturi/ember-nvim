return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
         
            dependencies = {
            "neovim-treesitter/treesitter-parser-registry",
        },
        build = ":TSUpdate",

        config = function()
            require("nvim-treesitter").setup({
                install_dir = vim.fn.stdpath("data") .. "/site",
            })

            -- Enable Treesitter highlighting
            local languages = {
                "c",
                "cpp",
                "lua",
                "python",
                "javascript",
                "typescript",
                "tsx",
                "bash",
                "go",
                "rust",
                "java",
                "sql",
                "html",
                "css",
                "c#",
            }

            vim.api.nvim_create_autocmd("FileType", {
                pattern = languages,
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
}

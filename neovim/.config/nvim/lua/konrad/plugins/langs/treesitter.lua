return { -- Highlight, edit, and navigate code
    "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        event = { "BufReadPre", "BufNewFile" },
        branch = "master",
        main = "nvim-treesitter.configs",
        opts = {
            auto_install = true,
            highlight = { enable = true },
            indent = { enable = true },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<C-Space>",
                    node_incremental = "<C-Space>",
                    scope_incremental = false,
                    node_decremental = "<BS>",
                },
            },
            ensure_installed = {
                "vim",
                "vimdoc",
                "lua",
                "luadoc",
                "markdown",
                "markdown_inline",
            },
        },
}

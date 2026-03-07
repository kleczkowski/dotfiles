return {
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        opts = {},
    }, 
    {
        "folke/todo-comments.nvim",
        event = "VimEnter",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = { signs = false },
    },
    {
        "kylechui/nvim-surround",
        event = { "BufReadPre", "BufNewFile" },
        version = "*", -- Use for stability; omit to use `main` branch for the latest features
        config = true,
    },
    {
        "numToStr/Comment.nvim",
        opts = {},
    },
    {
        "nmac427/guess-indent.nvim",
        event = "VeryLazy",
        opts = {},
    },
}

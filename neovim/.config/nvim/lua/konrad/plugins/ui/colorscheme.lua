return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        opts = {},
        config = function()
            vim.cmd.set "termguicolors"
            vim.cmd("colorscheme catppuccin")
        end,
    },
}

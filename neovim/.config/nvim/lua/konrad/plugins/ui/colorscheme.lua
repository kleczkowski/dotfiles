return {
    {
        "eliseshaffer/darklight.nvim",
        priority = 1000,
        dependencies = {
            {
                "catppuccin/nvim",
                name = "catppuccin",
                opts = {},
            },
        },
        config = function()
            require("darklight").setup {
                mode = "colorscheme",
                light_mode_colorscheme = "catppuccin-latte",
                dark_mode_colorscheme = "catppuccin-mocha",
            }
            local key = vim.api.nvim_set_keymap
            key('n', '<leader>ml', ":DarkLightSwitch<CR>", { noremap = true })
            vim.cmd.set "termguicolors"
            vim.cmd.colorscheme "catppuccin-latte"
        end,
    },
}

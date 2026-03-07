return {
    'alexghergh/nvim-tmux-navigation',
    config = function()
        require 'nvim-tmux-navigation'.setup {
            disable_when_zoomed = true, -- defaults to false
            keybindings = {
                left = "<C-h>",
                down = "<C-j>",
                up = "<C-k>",
                right = "<C-l>",
                last_active = "<C-\\>",
                next = "<C-Space>",
            }
        }

        -- Resize panes with Alt + arrow keys
        vim.keymap.set("n", "<M-k>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
        vim.keymap.set("n", "<M-j>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
        vim.keymap.set("n", "<M-h>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
        vim.keymap.set("n", "<M-l>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

        -- Equalize all window sizes
        vim.keymap.set("n", "<C-=>", "<C-w>=", { desc = "Equalize window sizes" })
    end
}

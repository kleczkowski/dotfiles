return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        enabled = false,
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            { "<leader>t",  "<cmd>Neotree toggle<cr>",     desc = "Toggle Explorer" },
            { "<leader>tf", "<cmd>Neotree focus<cr>",      desc = "Focus Explorer" },
            { "<leader>tg", "<cmd>Neotree git_status<cr>", desc = "Git Status" },
            { "<leader>tb", "<cmd>Neotree buffers<cr>",    desc = "Buffers" },
            { "<leader>tr", "<cmd>Neotree reveal<cr>",     desc = "Reveal Current File" },
        },
        opts = {
            close_if_last_window = false,
            enable_diagnostics = true,
            enable_git_status = true,
            popup_border_style = "rounded",
            sort_case_insensitive = false,
            filesystem = {
                hijack_netrw_behavior = "open_current",
                filtered_items = {
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
            },
            window = { width = 30 },
        },
    },
    {
        "antosha417/nvim-lsp-file-operations",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-neo-tree/neo-tree.nvim",
        },
        config = function()
            require("lsp-file-operations").setup()
        end,
    },
    {
        "s1n7ax/nvim-window-picker",
        version = "2.*",
        config = function()
            require("window-picker").setup({
                filter_rules = {
                    include_current_win = false,
                    autoselect_one = true,
                    bo = {
                        filetype = { "neo-tree", "neo-tree-popup", "notify" },
                        buftype = { "terminal", "quickfix" },
                    },
                },
            })
        end,
    },
}

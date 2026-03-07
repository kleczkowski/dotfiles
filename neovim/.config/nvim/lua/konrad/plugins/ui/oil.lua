return {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    opts = {
        default_file_explorer = true,
        columns = {
            "icon",
            "permissions",
            "size",
            "mtime",
        },
        buf_options = {
            buflisted = false,
            bufhidden = "hide",
        },
        win_options = {
            wrap = false,
            signcolumn = "no",
            cursorcolumn = false,
            foldcolumn = "0",
            spell = false,
            list = false,
            conceallevel = 3,
            concealcursor = "nvic",
        },
        skip_confirm_for_simple_edits = false,
        prompt_save_on_select_new_entry = true,
        cleanup_delay_ms = 2000,
        lsp_file_methods = {
            enabled = true,
            timeout_ms = 1000,
            autosave_changes = false,
        },
        constrain_cursor = "editable",
        watch_for_changes = true,
        keymaps = {
            ["q"]     = { "actions.close", mode = "n" },
            ["g?"]    = { "actions.show_help", mode = "n" },
            ["<CR>"]  = "actions.select",
            ["<C-s>"] = { "actions.select", opts = { vertical = true } },   -- open in vertical split
            ["<C-h>"] = { "actions.select", opts = { horizontal = true } }, -- open in horizontal split
            ["<C-t>"] = { "actions.select", opts = { tab = true } },        -- open in new tab
            ["<C-p>"] = "actions.preview",                                  -- toggle preview
            ["<C-c>"] = { "actions.close", mode = "n" },
            ["<C-l>"] = "actions.refresh",
            ["-"]     = { "actions.parent", mode = "n" },   -- go up a directory
            ["_"]     = { "actions.open_cwd", mode = "n" }, -- open cwd
            ["`"]     = { "actions.cd", mode = "n" },       -- :cd to current dir
            ["~"]     = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
            ["gs"]    = { "actions.change_sort", mode = "n" },
            ["gx"]    = "actions.open_external",                 -- open with system app
            ["g."]    = { "actions.toggle_hidden", mode = "n" }, -- toggle dotfiles
            ["g\\"]   = { "actions.toggle_trash", mode = "n" },  -- toggle trash view
        },
        use_default_keymaps = true,
        view_options = {
            show_hidden = false,
            is_hidden_file = function(name, _bufnr)
                return vim.startswith(name, ".")
            end,
            is_always_hidden = function(name, _bufnr)
                return name == ".git"
            end,
            sort = {
                { "type", "asc" },
                { "name", "asc" },
            },
        },
        extra_scp_args = {},
        git = {
            add = function(_path)
                return false
            end,
            mv = function(_src_path, _dest_path)
                return false
            end,
            rm = function(_path)
                return false
            end,
        },
        float = {
            padding = 2,
            max_width = 90,
            max_height = 0,
            border = "rounded",
            win_options = {
                winblend = 0,
            },
            get_win_title = nil,
            preview_split = "auto",
            override = function(conf)
                return conf
            end,
        },
        preview_win = {
            update_on_cursor_moved = true,
            preview_method = "fast_scratch",
            disable_preview = function(_filename)
                return false
            end,
            win_options = {},
        },
        confirmation = {
            max_width = 0.9,
            min_width = { 40, 0.4 },
            width = nil,
            max_height = 0.9,
            min_height = { 5, 0.1 },
            height = nil,
            border = "rounded",
            win_options = {
                winblend = 0,
            },
        },
        progress = {
            max_width = 0.9,
            min_width = { 40, 0.4 },
            width = nil,
            max_height = { 10, 0.9 },
            min_height = { 5, 0.1 },
            height = nil,
            border = "rounded",
            minimized_border = "none",
            win_options = {
                winblend = 0,
            },
        },
        ssh = {
            border = "rounded",
        },
        keymaps_help = {
            border = "rounded",
        },
    },
    keys = {
        { "-",          "<Cmd>Oil<CR>",                                      mode = "n", noremap = true, silent = true, desc = "Open parent directory (oil)" },
        { "<leader>-",  function() require("oil").open_float() end,          mode = "n", noremap = true, silent = true, desc = "Open oil (float)" },
        { "<leader>e",  function() require("oil").open(vim.fn.getcwd()) end, mode = "n", noremap = true, silent = true, desc = "Open oil at cwd" },
        { "<leader>fe", function() require("oil").open_float() end,          mode = "n", noremap = true, silent = true, desc = "Toggle oil float" },
    },
}

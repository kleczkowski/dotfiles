return {
    {
        "yetone/avante.nvim",
        event = "VeryLazy",
        version = false, -- always build from latest commit
        opts = {
            -- ----------------------------------------------------------------
            -- Default provider. Switch anytime with :AvanteSwitchProvider <name>
            --   "copilot"    — GitHub Copilot subscription (no extra key)
            --   "claude"     — Anthropic Max/Pro OAuth (no extra key)
            --   "claude-code" — ACP agent (requires ANTHROPIC_API_KEY)
            -- ----------------------------------------------------------------
            provider = "copilot",

            -- ----------------------------------------------------------------
            -- Providers (migrated structure — was top-level claude/copilot tables)
            -- request body fields (temperature, max_tokens) now live in
            -- extra_request_body per the migration guide.
            -- ----------------------------------------------------------------
            providers = {
                -- Anthropic Claude — authenticates via Max/Pro subscription OAuth.
                -- On first open, a browser window will ask you to log in and paste
                -- a code back into Neovim. No API key required.
                -- Switch to this provider with: :AvanteSwitchProvider claude
                claude = {
                    endpoint = "https://api.anthropic.com",
                    model = "claude-sonnet-4-20250514",
                    auth_type = "max", -- OAuth via your Max/Pro subscription
                    timeout = 30000,
                    extra_request_body = {
                        temperature = 0,
                        max_tokens = 8096,
                    },
                },

                -- GitHub Copilot — routes through your existing subscription,
                -- no separate Anthropic API key required.
                copilot = {
                    endpoint = "https://api.githubcopilot.com",
                    model = "claude-sonnet-4-20250514", -- Claude via Copilot
                    auto_select_model = true, -- let Copilot pick the best model (0.33x token cost)
                    proxy = nil,
                    allow_insecure = false,
                    timeout = 30000,
                    extra_request_body = {
                        temperature = 0,
                        max_tokens = 8096,
                    },
                },
            },

            -- ----------------------------------------------------------------
            -- Behaviour
            -- ----------------------------------------------------------------
            auto_suggestions_provider = "copilot",
            cursor_applying_provider = nil, -- use same as active provider

            behaviour = {
                auto_suggestions = false, -- enable if you want always-on hints
                auto_set_highlight_group = true,
                auto_set_keymaps = true,
                auto_apply_diff_after_generation = false,
                support_paste_from_clipboard = false,
                minimize_diff = true,
                enable_token_counting = true,
            },

            -- Increase debounce to reduce Copilot token refresh frequency (see issue #1048)
            suggestion = {
                debounce = 1500,
                throttle = 1500,
            },

            -- ----------------------------------------------------------------
            -- UI
            -- ----------------------------------------------------------------
            hints = { enabled = true },

            input = {
                provider = "dressing", -- noice.nvim hooks into vim.ui.input globally;
                -- "native" lets it intercept avante's prompts
            },

            windows = {
                position = "right", -- "left" | "right" | "top" | "bottom"
                wrap = true,
                width = 30, -- % of total width
                height = 30, -- % (used when position is top/bottom)
                sidebar_header = {
                    enabled = true,
                    align = "center",
                    rounded = true,
                },
                input = {
                    prefix = "> ",
                    height = 8,
                },
                edit = {
                    border = "rounded",
                    start_insert = true,
                },
                ask = {
                    floating = false,
                    start_insert = true,
                    border = "rounded",
                    focus_on_apply = "ours",
                },
            },

            highlights = {
                diff = {
                    current = "DiffText",
                    incoming = "DiffAdd",
                },
            },

            diff = {
                autojump = false,
                list_opener = "copen",
                override_timeoutlen = 500,
            },

            -- ----------------------------------------------------------------
            -- Keymaps  (set auto_set_keymaps = false above to override fully)
            -- ----------------------------------------------------------------
            mappings = {
                diff = {
                    ours = "co",
                    theirs = "ct",
                    all_theirs = "ca",
                    both = "cb",
                    cursor = "cc",
                    next = "]x",
                    prev = "[x",
                },
                suggestion = {
                    accept = "<M-l>",
                    next = "<M-]>",
                    prev = "<M-[>",
                    dismiss = "<C-]>",
                },
                jump = {
                    next = "]]",
                    prev = "[[",
                },
                submit = {
                    normal = "<CR>",
                    insert = "<C-s>",
                },
                cancel = {
                    normal = { "<C-c>", "<Esc>" },
                    insert = { "<C-c>" },
                },
                sidebar = {
                    apply_all = "A",
                    apply_cursor = "a",
                    retry_user_request = "r",
                    edit_user_request = "e",
                    switch_windows = "<Tab>",
                    reverse_switch_windows = "<S-Tab>",
                    remove_file = "d",
                    add_file = "@",
                    close = { "<Esc>", "q" },
                    close_from_input = nil,
                },
            },
        },

        -- ----------------------------------------------------------------
        -- Build step (required — compiles the Rust tiktoken helper)
        -- ----------------------------------------------------------------
        build = "make",
        -- Windows users: build = "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"

        -- ----------------------------------------------------------------
        -- Dependencies
        -- ----------------------------------------------------------------
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "stevearc/dressing.nvim",
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",

            -- Copilot integration — loaded eagerly (no event) so the session token
            -- is ready when avante initializes on VeryLazy.
            {
                "zbirenbaum/copilot.lua",
                lazy = false,
                config = function()
                    require("copilot").setup({
                        suggestion = { enabled = false },
                        panel = { enabled = false },
                    })
                end,
            },

            -- Optional but recommended
            "nvim-tree/nvim-web-devicons", -- file-type icons
            {
                "HakonHarnes/img-clip.nvim", -- paste images into chat
                event = "VeryLazy",
                opts = {
                    default = {
                        embed_image_as_base64 = false,
                        prompt_for_file_name = false,
                        drag_and_drop = { insert_mode = true },
                        use_absolute_path = true,
                    },
                },
            },
            {
                "MeanderingProgrammer/render-markdown.nvim", -- pretty markdown in sidebar
                opts = {
                    file_types = { "markdown", "Avante" },
                },
                ft = { "markdown", "Avante" },
            },
        },
    },
}

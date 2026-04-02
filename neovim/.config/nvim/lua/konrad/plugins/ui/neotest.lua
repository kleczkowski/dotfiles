return {
    "nvim-neotest/neotest",
    dependencies = {
        "nvim-neotest/nvim-nio",
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "antoinemadec/FixCursorHold.nvim",
        "nvim-neotest/neotest-python",
        "MrcJkb/neotest-haskell",
    },
    keys = {
        { "<leader>ut", "<cmd>lua require('neotest').run.run()<cr>",                        desc = "Run Nearest Test" },
        { "<leader>uf", "<cmd>lua require('neotest').run.run(vim.fn.expand('%'))<cr>",      desc = "Run Current File" },
        { "<leader>us", "<cmd>lua require('neotest').run.stop()<cr>",                       desc = "Stop Test" },
        { "<leader>ua", "<cmd>lua require('neotest').run.run(vim.uv.cwd())<cr>",            desc = "Run All Tests" },
        { "<leader>ul", "<cmd>lua require('neotest').run.run_last()<cr>",                   desc = "Run Last Test" },
        { "<leader>uo", "<cmd>lua require('neotest').output.open({ enter = true })<cr>",    desc = "Open Output" },
        { "<leader>uO", "<cmd>lua require('neotest').output_panel.toggle()<cr>",            desc = "Toggle Output Panel" },
        { "<leader>uS", "<cmd>lua require('neotest').summary.toggle()<cr>",                 desc = "Toggle Summary" },
        { "<leader>uw", "<cmd>lua require('neotest').watch.toggle(vim.fn.expand('%'))<cr>", desc = "Toggle Watch File" },
    },
    config = function ()
        require("neotest").setup({
            adapters = {
                require("neotest-python")({
                    python = ".venv/bin/python",
                    pytest_discover_instances = true,
                }),
                require("neotest-haskell"),
            },
            status = {
                virtual_text = true,
                signs = true,
            },
            output = {
                open_on_run = false,
            },
            quickfix = {
                open = false,
            },
            summary = {
                animated = true,
                enabled = true,
                expand_errors = true,
                follow = true,
                mappings = {
                    attach       = "a",
                    clear_marked = "M",
                    clear_target = "T",
                    debug        = "d",
                    debug_marked = "D",
                    expand       = { "<cr>", "<2-LeftMouse>" },
                    expand_all   = "e",
                    help         = "?",
                    jump         = "i",
                    mark         = "m",
                    next_failed  = "J",
                    output       = "o",
                    prev_failed  = "K",
                    run          = "r",
                    run_marked   = "R",
                    short        = "O",
                    stop         = "s",
                    target       = "t",
                    watch        = "w",
                },
            },
        })
    end,
}

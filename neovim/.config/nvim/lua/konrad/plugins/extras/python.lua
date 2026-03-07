return {
    "joshzcold/python.nvim",
    ft = { "python" },
    dependencies = {
        "mfussenegger/nvim-dap",
        "mfussenegger/nvim-dap-python",
        "neovim/nvim-lspconfig",
        "L3MON4D3/LuaSnip",
        "nvim-neotest/neotest",
        "nvim-neotest/neotest-python",
    },
    keys = {
        { "<leader>pv",   "<cmd>Python venv pick<cr>",              desc = "Pick venv" },
        { "<leader>pi",   "<cmd>Python venv install<cr>",           desc = "Install venv" },
        { "<leader>pd",   "<cmd>Python dap<cr>",                    desc = "DAP config" },
        { "<leader>ptt",  "<cmd>Python test test<cr>",              desc = "Run test suite" },
        { "<leader>ptm",  "<cmd>Python test test_method<cr>",       desc = "Run test method" },
        { "<leader>ptf",  "<cmd>Python test test_file<cr>",         desc = "Run test file" },
        { "<leader>ptdd", "<cmd>Python test test_debug<cr>",        desc = "Debug test suite" },
        { "<leader>ptdm", "<cmd>Python test test_method_debug<cr>", desc = "Debug test method" },
    },
    opts = {
        test = {
            test_runner = "pytest",
        },
    },
    config = function()
        require("neotest").setup({
            adapters = {
                require("neotest-python"),
            }
        })
        require("dap-python").setup("uv")
        require("dap-python").test_runner = 'pytest'
        require("python").setup({})
    end
}

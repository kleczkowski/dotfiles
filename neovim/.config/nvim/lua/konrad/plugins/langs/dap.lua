return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
        "jay-babu/mason-nvim-dap.nvim",
        "theHamsta/nvim-dap-virtual-text",
    },
    event = { "VeryLazy" },
    keys = {
        {
            "<leader>d",
            group = "Debugger",
            desc = "Debug",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dd",
            function()
                require("dap").toggle_breakpoint()
            end,
            desc = "Toggle Breakpoint",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dC",
            function()
                vim.ui.input({ prompt = "Condition?" }, function(condition)
                    require("dap").set_breakpoint(condition)
                end)
            end,
            desc = "Set Breakpoint Condition",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dH",
            function()
                vim.ui.input({ prompt = "Hit Condition?" }, function(hit_condition)
                    require("dap").set_breakpoint(nil, hit_condition)
                end)
            end,
            desc = "Set Breakpoint with Hit Condition",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dL",
            function()
                vim.ui.input({ prompt = "Log message?" }, function(log_message)
                    require("dap").set_breakpoint(nil, nil, log_message)
                end)
            end,
            desc = "Set Breakpoint with Log Message",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dc",
            function()
                require("dap").continue()
            end,
            desc = "Continue",
            nowait = true,
            remap = false,
        },
        {
            "<leader>di",
            function()
                require("dap").step_into()
            end,
            desc = "Step Into",
            nowait = true,
            remap = false,
        },
        {
            "<leader>do",
            function()
                require("dap").step_over()
            end,
            desc = "Step Over",
            nowait = true,
            remap = false,
        },
        {
            "<leader>du",
            function()
                require("dap").step_out()
            end,
            desc = "Step Out",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dr",
            function()
                require("dap").repl.open()
            end,
            desc = "Open REPL",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dl",
            function()
                require("dap").run_last()
            end,
            desc = "Run Last",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dq",
            function()
                require("dap").terminate()
                require("dapui").close()
                require("nvim-dap-virtual-text").toggle()
            end,
            desc = "Terminate",
            nowait = true,
            remap = false,
        },
        {
            "<leader>db",
            function()
                require("dap").list_breakpoints()
            end,
            desc = "List Breakpoints",
            nowait = true,
            remap = false,
        },
        {
            "<leader>de",
            function()
                require("dap").set_exception_breakpoints { "all" }
            end,
            desc = "Set Exception Breakpoints",
            nowait = true,
            remap = false,
        },
        {
            "<leader>dx",
            function()
                require("dap").clear_breakpoints()
            end,
            desc = "Clear Breakpoints",
            nowait = true,
            remap = false,
        },
    },
    config = function()
        vim.fn.sign_define(
            "DapBreakpoint",
            { text = "", texthl = "DapBreakpoint", linehl = "", numhl = "" }
        )
        vim.fn.sign_define(
            "DapBreakpointRejected",
            { text = "", texthl = "DapBreakpoint", linehl = "", numhl = "" }
        )
        vim.fn.sign_define(
            "DapBreakpointCondition",
            { text = "", texthl = "DapBreakpointCondition", linehl = "", numhl = "" }
        )
        vim.fn.sign_define(
            "DapLogPoint",
            { text = "", texthl = "DapLogPoint", linehl = "", numhl = "" }
        )
        vim.fn.sign_define(
            "DapStopped",
            { text = "", texthl = "DapBreakpointYellow", linehl = "", numhl = "" }
        )
        require("dapui").setup {
            icons = { expanded = "▾", collapsed = "▸" },
            layouts = {
                {
                    elements = {
                        { id = "scopes", size = 0.25 },
                        "breakpoints",
                        "stacks",
                        "watches",
                    },
                    size = 10, -- columns
                    position = "bottom",
                },
            },
        }
        require("dap").listeners.before.attach.dapui_config = function()
            require("dapui").open()
        end
        require("dap").listeners.before.launch.dapui_config = function()
            require("dapui").open()
        end
        require("dap").listeners.before.event_terminated.dapui_config = function()
            require("dapui").close()
        end
        require("dap").listeners.before.event_exited.dapui_config = function()
            require("dapui").close()
        end
    end,
}

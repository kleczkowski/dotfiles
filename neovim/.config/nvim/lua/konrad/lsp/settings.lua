vim.diagnostic.config({
    severity_sort = true,
    float = { border = "rounded", source = "if_many" },
    underline = { severity = vim.diagnostic.severity.ERROR },
    signs = vim.g.have_nerd_font and {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
        },
    } or {},
    virtual_text = {
        source = "if_many",
        spacing = 2,
        format = function(diagnostic)
            local diagnostic_message = {
                [vim.diagnostic.severity.ERROR] = diagnostic.message,
                [vim.diagnostic.severity.WARN] = diagnostic.message,
                [vim.diagnostic.severity.INFO] = diagnostic.message,
                [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
        end,
    },
})

local common = require("konrad.lsp.common")

vim.lsp.config("*", {
    root_markers = { ".git" },
    capabilities = common.capabilities,
    on_attach = common.on_attach,
})

vim.lsp.config("lua_ls", {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    settings = {
        Lua = {
            runtime = { version = "LuaJIT" },
            workspace = {
                checkThirdParty = false,
                library = vim.api.nvim_get_runtime_file("", true),
            },
            diagnostics = { globals = { "vim" } },
            telemetry = { enable = false },
        },
    },
})

-- vim.lsp.config("rust_analyzer", {
--     cmd = { "rust-analyzer" },
--     filetypes = { "rust" },
--     settings = {
--         ["rust-analyzer"] = {
--             check = { command = "clippy" },
--             cargo = { allFeatures = true },
--         },
--     },
-- })

vim.lsp.config("hls", {
    cmd = { "haskell-language-server-wrapper" },
    filetypes = { "haskell", "lhaskell", "alex", "happy" },
    settings = {
        ["haskell"] = {
            formattingProvider = "fourmolu",
        },
    },
})

vim.lsp.config("pyright", {
    cmd = { "basedpyright-langserver", "--stdio" },
    filetypes = { "python" },
    settings = {
        python = {
            venvPath = ".venv"
        },
        basedpyright = {
            analysis = {
                typeCheckingMode = "standard", -- off | basic | standard | strict | all
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                autoImportCompletions = true,
                diagnosticMode = "workspace", -- openFilesOnly | workspace
                inlayHints = {
                    variableTypes = true,
                    functionReturnTypes = true,
                    callArgumentNames = true,
                    genericTypes = false,
                },
            },
        },
    },
})

local M = {}

local blink_capabilities = require("blink.cmp").get_lsp_capabilities()
M.capabilities = blink_capabilities

function M.on_attach(client_id, bufnr)
    local function map(keys, func, desc, mode)
        mode = mode or "n"
        vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
    end

    map("[d", function()
        vim.diagnostic.jump({ count = -1 })
    end, "Go to previous diagnostics")
    map("]d", function()
        vim.diagnostic.jump({ count = 1 })
    end, "Go to next diagnostics")
    map("K", vim.lsp.buf.hover, "Hover")
    map("<Leader>e", vim.diagnostic.open_float, "Show diagnostics popup")
    map("<Leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
    map("<Leader>ca", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
    map("grr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")
    map("gi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")
    map("gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
    map("gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
    map("grO", require("telescope.builtin").lsp_document_symbols, "Open Document Symbols")
    map("grW", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")
    map("grt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")

    local client = vim.lsp.get_client_by_id(client_id)
    local function client_supports_method(method)
        return client and client:supports_method(method, bufnr)
    end

    if client_supports_method("textDocument/documentHighlight") then
        local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
            buffer = bufnr,
            group = highlight_augroup,
            callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd("LspDetach", {
            group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
            callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds({
                    group = "lsp-highlight",
                    buffer = event2.buf,
                })
            end,
        })
    end

    if client_supports_method("textDocument/inlayHint") then
        map("<leader>h", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }))
        end, "[T]oggle Inlay [H]ints")
    end

    vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        callback = function()
            local ok, conform = pcall(require, "conform")
            if ok then
                conform.format({ bufnr = bufnr })
            end
        end,
    })
end

return M

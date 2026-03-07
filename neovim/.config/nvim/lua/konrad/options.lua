local hostname = vim.uv.os_gethostname()

if hostname == "KONRAD-SURFACE" then
    vim.g.mapleader = " "
    vim.g.maplocalleader = " "
elseif hostname == "KONRAD-DESKTOP" then
    vim.g.mapleader = "\\"
    vim.g.maplocalleader = "\\"
end

vim.g.have_nerd_font = true

vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.smarttab = true
vim.o.smartindent = true

vim.o.number = true
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.inccommand = "split"
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.cmdheight = 0

vim.schedule(function()
    vim.o.clipboard = "unnamedplus"
end)

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

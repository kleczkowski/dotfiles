return {
    'mrcjkb/rustaceanvim',
    version = '^8', -- Recommended
    ft = { "rust" },
    dependencies = {
        "nvim-neotest/neotest",
    },
    lazy = false, -- This plugin is already lazy
    config = function()
        require("neotest").setup({
            adapters = { require("rustaceanvim.neotest") }
        })
    end,
}

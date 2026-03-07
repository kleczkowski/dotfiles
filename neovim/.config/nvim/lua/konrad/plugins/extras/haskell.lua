return {
    'mrcjkb/haskell-tools.nvim',
    version = '^7', -- Recommended
    ft = { "haskell", "lhaskell" },
    lazy = false,   -- This plugin is already lazy
    dependencies = {
        "nvim-neotest/neotest",
        "MrcJkb/neotest-haskell",
    },
    config = function()
        require("neotest").setup({
            adapters = { require("neotest-haskell") },
        })
    end
}

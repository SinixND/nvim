-- lazydev.nvim is a plugin that properly configures LuaLS for editing your Neovim config by lazily updating your workspace libraries.
return {
    {
        "https://github.com/folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {

        },
    },
    -- {
    --     -- optional cmp completion source for require statements and module annotations
    --     "https://github.com/hrsh7th/nvim-cmp",
    --     opts = function(_, opts)
    --         opts.sources = opts.sources or {}
    --         table.insert(opts.sources, {
    --             name = "lazydev",
    --             group_index = 0, -- set group index to 0 to skip loading LuaLS completions
    --         })
    --     end,
    -- },
}

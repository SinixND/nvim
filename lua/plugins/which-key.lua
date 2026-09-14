---@diagnostic disable: undefined-global

-- Add which-key mappings
return {
    'folke/which-key.nvim',

    event = "VeryLazy",

    opts_extend = {
        "spec"
    },

    opts = {
        -- defaults = {
        -- },

        ---@type false | "classic" | "modern" | "helix"
        -- preset = "classic",

        sort = {
            "alphanum"
        },

        win = {
            height = {
                -- min = 1,
                max = 11
            },
        },

        spec = {
            { '<leader>g', group = "+git", },
            { '<leader>m', group = "+make", },
        },
    },

    keys = {
        { '<leader><leader>', '<ESC>', desc = "ESC" },
    },

    config = function(_, opts)
        local wk = require("which-key")

        wk.setup(opts)

        wk.add({
            keys,
        })
    end,
}

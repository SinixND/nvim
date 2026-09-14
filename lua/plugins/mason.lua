return {
    "williamboman/mason.nvim",

    opts = {
    },

    -- Mapping
    vim.keymap.set('n', '<leader>M', ':Mason<CR>', { desc = "Show Mason menu" })
}

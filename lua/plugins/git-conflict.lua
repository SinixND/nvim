return {
    "https://github.com/akinsho/git-conflict.nvim",
    version = "*",
    event = "BufReadPost",
    opts = {
        default_mappings = true,
        default_commands = true,
        disable_diagnostics = false,
        list_opener = 'copen',
        highlights = {
            incoming = 'DiffAdd',
            current = 'DiffText',
            ancestor = 'DiffDelete',
        },
    },

    config = function(_, opts)
        require("git-conflict").setup(opts)
        -- Mappings git conflict
        vim.keymap.set('n', "<leader>gh", ":GitConflictChooseOurs<CR>", { desc = "Choose HEAD" })
        vim.keymap.set('n', "<leader>gi", ":GitConflictChooseTheirs<CR>", { desc = "Choose incoming" })
        vim.keymap.set('n', "<leader>gB", ":GitConflictChooseBase<CR>", { desc = "Choose base" })
        vim.keymap.set('n', "<leader>gb", ":GitConflictChooseBoth<CR>", { desc = "Choose both" })
        vim.keymap.set('n', "<leader>gn", ":GitConflictChooseNone<CR>", { desc = "Choose none" })
        vim.keymap.set('n', "<leader>gn", ":GitConflictNextConflict<CR>", { desc = "Next conflict" })
        vim.keymap.set('n', "<leader>gp", ":GitConflictPrevConflict<CR>", { desc = "Previous conflict" })
        vim.keymap.set('n', "<leader>gq", ":GitConflictListQf<CR>", { desc = "List conflicts" })
    end,
}

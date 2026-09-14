-----------------------------------------------------------
-- Indent line configuration file
-----------------------------------------------------------
-- Extended indentation rules
-- Plugin: indent-blankline
-- url: https://github.com/lukas-reineke/indent-blankline.nvim

return {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    -- -@module "ibl"
    -- -@type ibl.config
    opts = {
        indent = { char = "▎" },
        exclude = {
            filetypes = {
                'lspinfo',
                'packer',
                'checkhealth',
                'help',
                'man',
                'dashboard',
                'git',
                'markdown',
                'text',
                'terminal',
                'NvimTree',
            },

            buftypes = {
                'terminal',
                'nofile',
                'quickfix',
                'prompt',
            },
        },
    }
}

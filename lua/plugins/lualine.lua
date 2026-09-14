return {
    'https://github.com/nvim-lualine/lualine.nvim',
    dependencies = { 'https://github.com/nvim-tree/nvim-web-devicons' },
    opts = {
        options = {
            icons_enabled = true,
            theme = "tokyonight",
            component_separators = { left = '|', right = '|' },
            section_separators = { left = '', right = '' },
            ignore_focus = {},
            always_divide_middle = true,
            always_show_tabline = true,
            globalstatus = false,
            disabled_filetypes = {
                statusline = {},
                winbar = {},
            },
            refresh = {
                statusline = 100,
                tabline = 100,
                winbar = 100,
            },
        },

        sections = {
            lualine_a = { 'mode' },
            lualine_b = { 'branch', 'diagnostics' },
            lualine_c = { 'filename' },
            lualine_x = { 'filetype' },
            lualine_y = { 'progress' },
            lualine_z = { 'location' }
        },

        inactive_sections = {
            lualine_a = {},
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = {}
        },
    },
}

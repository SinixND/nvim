return {
    -- config = function()
    -- 	vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
    -- end,
    {
        'cocopon/iceberg.vim',
        lazy = false,
        priority = 1000,
    },
    {
        'arcticicestudio/nord-vim',
        lazy = false,
        priority = 1000,
    },
    {
        "https://github.com/folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "night",
            transparent_background = true,
            on_colors = function(colors)
                -- colors.comment = "#888888" -- gray
            end,
            on_highlights = function(hl)
                -- hl.Normal = {
                -- 	bg = "none",
                -- }
            end,
            styles = {
                comments = { italic = false },
                keywords = { italic = false },
                functions = { italic = false },
                variables = { italic = false },
                sidebars = "transparent",
                floats = "transparent",
            }
        },
    },
}

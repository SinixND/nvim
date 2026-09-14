vim.g.maplocalleader = "\\"

return {
    "lervag/vimtex",
    lazy = false,
    dependencies = {
        "saghen/blink.compat",
        version = "*",
        lazy = true,
        opts = {},
    },

    opt = {

    },

    init = function()
        --global vimtex settings
        vim.g.vimtex_imaps_enabled = 0 --i.e., disable them

        --vimtex view settings
        -- Zathura settings
        vim.g.vimtex_view_method =
        'zathura' -- change this, depending on what you want to use.. sumatraPDF, skim, zathura, okular...
        vim.g.vimtex_view_general_options = '-reuse-instance -forward-search @tex @line @pdf'

        -- Okular settings
        -- vim.g.vimtex_view_general_viewer = 'okular'
        -- vim.g.vimtex_view_general_options = '--unique file:@pdf\\#src:@line@tex'

        --quickfix settings
        vim.g.vimtex_quickfix_open_on_warning = 0 --  don't open quickfix if there are only warnings
        vim.g.vimtex_quickfix_ignore_filters = { "Underfull", "Overfull",
            "LaTeX Warning: .\\+ float specifier changed to",
            "Package hyperref Warning: Token not allowed in a PDF string" }

        --vimtex compiler settings
        vim.g.vimtex_compiler_latexmk = {
            aux_dir = "aux", -- create a directory called aux that will contain all the auxiliary files
        }
        vim.g.vimtex_compiler_latexmk_engines = {
            _ = "-lualatex"
        }
    end,

    vim.keymap.set('n', '<leader>ll', ":VimtexCompile<CR>", { desc = "Compile" }),
    vim.keymap.set('n', '<leader>ls', ":VimtexCompileSS<CR>", { desc = "Compile single shot" }),
    vim.keymap.set('n', '<leader>lc', ":VimtexClean<CR>", { desc = "Clean" }),
    vim.keymap.set('n', '<leader>lv', ":VimtexView<CR>", { desc = "Jump to viewer" }),
    vim.keymap.set('n', '<leader>lt', ":VimtexTocToggle<CR>", { desc = "Toggle TOC" }),

    -- Mappings
    -- <localleader>li  |<plug>(vimtex-info)|                           `n`
    -- <localleader>lI  |<plug>(vimtex-info-full)|                      `n`
    -- <localleader>lt  |<plug>(vimtex-toc-open)|                       `n`
    -- <localleader>lT  |<plug>(vimtex-toc-toggle)|                     `n`
    -- <localleader>lq  |<plug>(vimtex-log)|                            `n`
    -- <localleader>lv  |<plug>(vimtex-view)|                           `n`
    -- <localleader>lr  |<plug>(vimtex-reverse-search)|                 `n`
    -- <localleader>ll  |<plug>(vimtex-compile)|                        `n`
    -- <localleader>lL  |<plug>(vimtex-compile-selected)|               `nx`
    -- <localleader>lS  |<plug>(vimtex-compile-ss)|                     `n`
    -- <localleader>lk  |<plug>(vimtex-stop)|                           `n`
    -- <localleader>lK  |<plug>(vimtex-stop-all)|                       `n`
    -- <localleader>le  |<plug>(vimtex-errors)|                         `n`
    -- <localleader>lo  |<plug>(vimtex-compile-output)|                 `n`
    -- <localleader>lg  |<plug>(vimtex-status)|                         `n`
    -- <localleader>lG  |<plug>(vimtex-status-all)|                     `n`
    -- <localleader>lc  |<plug>(vimtex-clean)|                          `n`
    -- <localleader>lC  |<plug>(vimtex-clean-full)|                     `n`
    -- <localleader>lm  |<plug>(vimtex-imaps-list)|                     `n`
    -- <localleader>lx  |<plug>(vimtex-reload)|                         `n`
    -- <localleader>lX  |<plug>(vimtex-reload-state)|                   `n`
    -- <localleader>ls  |<plug>(vimtex-toggle-main)|                    `n`
    -- <localleader>la  |<plug>(vimtex-context-menu)|                   `n`
    -- dse              |<plug>(vimtex-env-delete)|                     `n`
    -- dsc              |<plug>(vimtex-cmd-delete)|                     `n`
    -- ds$              |<plug>(vimtex-env-delete-math)|                `n`
    -- dsd              |<plug>(vimtex-delim-delete)|                   `n`
    -- cse              |<plug>(vimtex-env-change)|                     `n`
    -- csc              |<plug>(vimtex-cmd-change)|                     `n`
    -- cs$              |<plug>(vimtex-env-change-math)|                `n`
    -- csd              |<plug>(vimtex-delim-change-math)|              `n`
    -- tsf              |<plug>(vimtex-cmd-toggle-frac)|                `nx`
    --             |<plug>(vimtex-cmd-toggle-star-agn)|            `n`
    -- tsc              |<plug>(vimtex-cmd-toggle-star)|                `n`
    -- tss              |<plug>(vimtex-env-toggle-star)|                `n`
    -- tse              |<plug>(vimtex-env-toggle)|                     `n`
    -- ts$              |<plug>(vimtex-env-toggle-math)|                `n`
    -- tsb              |<plug>(vimtex-env-toggle-break)|               `n`
    -- <F6>             |<plug>(vimtex-env-surround-line)|              `n`
    --             |<plug>(vimtex-env-surround-operator)|          `n`
    -- <F6>             |<plug>(vimtex-env-surround-visual)|            `x`
    -- tsd              |<plug>(vimtex-delim-toggle-modifier)|          `nx`
    -- tsD              |<plug>(vimtex-delim-toggle-modifier-reverse)|  `nx`
    -- <F7>             |<plug>(vimtex-cmd-create)|                     `nxi`
    -- ]]               |<plug>(vimtex-delim-close)|                    `i`
    -- <F8>             |<plug>(vimtex-delim-add-modifiers)|            `n`
    -- ac               |<plug>(vimtex-ac)|                             `xo`
    -- ic               |<plug>(vimtex-ic)|                             `xo`
    -- ad               |<plug>(vimtex-ad)|                             `xo`
    -- id               |<plug>(vimtex-id)|                             `xo`
    -- ae               |<plug>(vimtex-ae)|                             `xo`
    -- ie               |<plug>(vimtex-ie)|                             `xo`
    -- a$               |<plug>(vimtex-a$)|                             `xo`
    -- i$               |<plug>(vimtex-i$)|                             `xo`
    -- aP               |<plug>(vimtex-aP)|                             `xo`
    -- iP               |<plug>(vimtex-iP)|                             `xo`
    -- am               |<plug>(vimtex-am)|                             `xo`
    -- im               |<plug>(vimtex-im)|                             `xo`
    -- %                |<plug>(vimtex-%)|                              `nxo`
    -- ]]               |<plug>(vimtex-]])|                             `nxo`
    -- ][               |<plug>(vimtex-][)|                             `nxo`
    -- []               |<plug>(vimtex-[])|                             `nxo`
    -- [[               |<plug>(vimtex-[[)|                             `nxo`
    -- ]m               |<plug>(vimtex-]m)|                             `nxo`
    -- ]M               |<plug>(vimtex-]M)|                             `nxo`
    -- [m               |<plug>(vimtex-[m)|                             `nxo`
    -- [M               |<plug>(vimtex-[M)|                             `nxo`
    -- ]n               |<plug>(vimtex-]n)|                             `nxo`
    -- ]N               |<plug>(vimtex-]N)|                             `nxo`
    -- [n               |<plug>(vimtex-[n)|                             `nxo`
    -- [N               |<plug>(vimtex-[N)|                             `nxo`
    -- ]r               |<plug>(vimtex-]r)|                             `nxo`
    -- ]R               |<plug>(vimtex-]R)|                             `nxo`
    -- [r               |<plug>(vimtex-[r)|                             `nxo`
    -- [R               |<plug>(vimtex-[R)|                             `nxo`
    -- ]/               |<plug>(vimtex-]/)|                             `nxo`
    -- ]*               |<plug>(vimtex-]star)|                          `nxo`
    -- [/               |<plug>(vimtex-[/)|                             `nxo`
    -- [*               |<plug>(vimtex-[star)|                          `nxo`
    -- K                |<plug>(vimtex-doc-package)|                    `n`
}
-- vim: ts=4 sts=4 sw=4 et

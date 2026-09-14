return {
    {
        'saghen/blink.cmp',
        version = '1.*',
        dependencies = {
            'L3MON4D3/LuaSnip',
            'micangl/cmp-vimtex',
        },
        opts = {
            -- See :h blink-cmp-config-keymap for defining your own keymap
            keymap = {
                preset = 'enter',
                ['<Tab>'] = {
                    function(cmp)
                        if cmp.is_active() then
                            return cmp.select_next()
                        elseif cmp.snippet_active() then
                            return cmp.snippet_forward()
                        else
                            return cmp.select_next()
                        end
                    end,
                    'select_next', 'fallback'
                },
                ['<S-Tab>'] = {
                    function(cmp)
                        if cmp.is_active() then
                            return cmp.select_prev()
                        elseif cmp.snippet_active() then
                            return cmp.snippet_backward()
                        else
                            return cmp.select_prev()
                        end
                    end,
                    "select_prev", "fallback",
                },
                ['<C-Space>'] = {
                    function(cmp)
                        if cmp.is_active() then
                            return cmp.hide()
                        end
                    end,
                    'show',
                    -- 'show_documentation', 'hide_documentation',
                    'fallback',
                },
                -- ['<ESC>'] = {
                -- 	'hide',
                -- 	'fallback'
                -- },
                ['<C-u>'] = { 'scroll_signature_up', 'fallback' },
                ['<C-d>'] = { 'scroll_signature_down', 'fallback' },
                ['<C-k>'] = { 'show_signature', 'hide_signature', 'fallback',
                },
            },

            appearance = {
                nerd_font_variant = 'mono'
            },

            completion = {
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 500,
                    treesitter_highlighting = true,
                },
                list = {
                    selection = {
                        preselect = false,
                        auto_insert = true,
                    },
                },
            },

            snippets = {
                preset = 'luasnip',
            },

            sources = {
                default = {
                    'lsp',
                    'snippets',
                    'vimtex',
                    'buffer',
                    'path',
                },
                providers = {
                    path = {
                        opts = {
                            get_cwd = function(_)
                                return vim.fn.getcwd()
                            end,
                        },
                    },
                    snippets = {
                        score_offset = 1,
                    },
                    vimtex = {
                        name = 'vimtex',
                        module = 'blink.compat.source',
                        score_offset = 3,
                    },
                },
            },

            cmdline = {
                enabled = true,
                keymap = {
                    ['<CR>'] = {
                        'accept',
                        'fallback',
                    },
                },
            },

            signature = {
                enabled = true
            },
        },

        opts_extend = {
            "sources.default",
        },
    },
    {
        'saghen/blink.compat',
        version = '*',
        opts = { impersonate_nvim_cmp = false },
    },
}

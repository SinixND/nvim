-- Language parser and highlighting
return {
    "https://github.com/nvim-treesitter/nvim-treesitter",
    lazy = false,
    event = {
        "BufReadPre",
        "BufNewFile",
    },

    build = ":TSUpdate",

    dependencies = {
        "https://github.com/windwp/nvim-ts-autotag",
        "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
        -- "https://github.com/nvim-treesitter/playground",
    },

    opts = {
        auto_install = true,

        highlight = {
            enable = true,
            -- Disable highlighting for latex
            disable = {
                "latex",
                "bibtex",
            },
            additional_vim_regex_highlighting = false,
        },

        indent = {
            enable = true
        },

        autotag = {
            enable = true,
        },

        ensure_installed = {
        },

        ignore_install = {
            'latex',
        },

        incremental_selection = {
            enable = true,
            keymaps = {
                init_selection = "<C-space>",
                node_incremental = "<C-space>",
                scope_incremental = false,
                node_decremental = "<bs>",
            },
        },

        rainbow = {
            enable = true,
            disable = { "html" },
            extended_mode = false,
            max_file_lines = nil,
        },

        context_commentstring = {
            enable = true,
            enable_autocmd = false,
        },

        textobjects = {
            select = {
                enable = true,
                -- Automatically jump forward to textobj, similar to targets.vim
                lookahead = true,
            },

            move = {
                enable = true,
                -- whether to set jumps in the jumplist
                set_jumps = true,
            },

            -- swap = {
            --     enable = true,
            --     swap_next = {
            --         ['<leader>a'] = '@parameter.inner',
            --     },
            --     swap_previous = {
            --         ['<leader>A'] = '@parameter.inner',
            --     },
            -- },

            include_sourrounding_whitespace = true,
        },
    },

    -- Mappings
    vim.keymap.set({ "n", "x", "o" }, "]f",
        function()
            require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
            vim.api.nvim_feedkeys('zt', 'n', false)
        end,
        { desc = "Function start" }),

    vim.keymap.set({ "n", "x", "o" }, "[f",
        function()
            require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
            vim.api.nvim_feedkeys('zt', 'n', false)
        end,
        { desc = "Function start" }),

    vim.keymap.set({ "n", "x", "o" }, "]F",
        function()
            require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
            vim.api.nvim_feedkeys('zb', 'n', false)
        end,
        { desc = "Function end" }),

    vim.keymap.set({ "n", "x", "o" }, "[F",
        function()
            require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
            vim.api.nvim_feedkeys('zb', 'n', false)
        end,
        { desc = "Function end" }),

    vim.keymap.set({ "x", "o" }, "af",
        function()
            require "nvim-treesitter-textobjects.select".select_textobject("@function.outer", "textobjects")
        end,
        { desc = "Function" }),

    vim.keymap.set({ "x", "o" }, "if",
        function()
            require "nvim-treesitter-textobjects.select".select_textobject("@function.inner", "textobjects")
        end,
        { desc = "Function" }),

    vim.keymap.set({ "x", "o" }, "ac",
        function()
            require "nvim-treesitter-textobjects.select".select_textobject("@class.outer", "textobjects")
        end,
        { desc = "Class" }),

    vim.keymap.set({ "x", "o" }, "ic",
        function()
            require "nvim-treesitter-textobjects.select".select_textobject("@class.inner", "textobjects")
        end,
        { desc = "Class" }),
}

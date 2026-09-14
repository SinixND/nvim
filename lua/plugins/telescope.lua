-- Fuzzy Finder (files, lsp, etc)
return {
    {
        'nvim-telescope/telescope.nvim',

        event = 'VimEnter',

        dependencies = {
            'nvim-lua/plenary.nvim',

            {
                -- If encountering errors, see telescope-fzf-native README for installation instructions
                'nvim-telescope/telescope-fzf-native.nvim',

                -- `build` is used to run some command when the plugin is installed/updated.
                -- This is only run then, not every time Neovim starts up.
                build = 'make',

                -- `cond` is a condition used to determine whether this plugin should be
                -- installed and loaded.
                cond = function()
                    return vim.fn.executable 'make' == 1
                end,
            },

            'nvim-telescope/telescope-ui-select.nvim',
            'nvim-telescope/telescope-live-grep-args.nvim',

            -- Useful for getting pretty icons, but requires a Nerd Font.
            {
                'nvim-tree/nvim-web-devicons',
                enabled = vim.g.have_nerd_font
            },
        },

        config = function()
            -- Telescope is a fuzzy finder that comes with a lot of different things that
            -- it can fuzzy find! It's more than just a "file finder", it can search
            -- many different aspects of Neovim, your workspace, LSP, and more!
            --
            -- The easiest way to use Telescope, is to start by doing something like:
            --  :Telescope help_tags
            --
            -- After running this command, a window will open up and you're able to
            -- type in the prompt window. You'll see a list of `help_tags` options and
            -- a corresponding preview of the help.
            --
            -- Two important keymaps to use while in Telescope are:
            --  - Insert mode: <c-/>
            --  - Normal mode: ?
            --
            -- This opens a window that shows you all of the keymaps for the current
            -- Telescope picker. This is really useful to discover what Telescope can
            -- do as well as how to actually do it!

            -- [[ Configure Telescope ]]
            -- See `:help telescope` and `:help telescope.setup()`
            require('telescope').setup({
                -- You can put your default mappings / updates / etc. in here
                --  All the info you're looking for is in `:help telescope.setup()`
                defaults = {
                    vimgrep_arguments = {
                        "rg",
                        -- "--pretty",
                        "--color=never",
                        "--no-heading",
                        "--line-number",
                        "--with-filename",
                        "--column",
                        "--smart-case",
                        "--hidden",
                        -- "--glob=!.git/",
                        -- "-w",
                        "--trim",
                        "--multiline",
                        "--pcre2",
                    },

                    -- split_keywords = {
                    --   ["find_command"] = false,
                    --   ["vimgrep_arguments"] = false,
                    --   ["sections"] = false,
                    --   ["search_dirs"] = false,
                    --   ["symbols"] = false,
                    --   ["ignore_symbols"] = false,
                    -- },

                    -- mappings = {
                    --   i = { ['<c-enter>'] = 'to_fuzzy_refine' },
                    -- },

                    -- pickers = {},

                    path_display = {
                        filename_first = {
                            -- reverse_directories = true,
                        },
                    },

                    extensions = {
                        ['ui-select'] = {
                            require('telescope.themes').get_dropdown(),
                        },
                    },

                    file_ignore_patterns = {
                        "doc/",
                        "lib/",
                    },
                },
            })
            -- Enable live-grep-args
            require('telescope').load_extension("live_grep_args")

            -- Enable Telescope extensions if they are installed
            pcall(require('telescope').load_extension, 'fzf')
            pcall(require('telescope').load_extension, 'ui-select')
            pcall(require('telescope').load_extension, 'vstask')
            -- pcall(require('telescope').load_extension, 'dap')

            -- See `:help telescope.builtin`
            local builtin = require('telescope.builtin')

            -- Mappings
            vim.keymap.set('n', '<leader>f', '', { desc = "Telescope" })
            vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Search help" })
            vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = "Search keymaps" })
            vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Search files" })
            vim.keymap.set('n', '<leader>fl', builtin.resume, { desc = "Repeat last" })
            vim.keymap.set('n', '<leader>fs', builtin.builtin, { desc = "Search select Telescope" })
            vim.keymap.set('n', '<leader>fw', builtin.grep_string, { desc = "Search current word" })
            -- vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Search by grep" })
            vim.keymap.set('n', '<leader>fg', ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>",
                { desc = "Search by live grep" })
            vim.keymap.set('n', '<leader>fe', builtin.diagnostics, { desc = "Search diagnostics" })
            vim.keymap.set('n', '<leader>fr', builtin.registers, { desc = "Search registers" })
            vim.keymap.set('n', '<leader>f.', builtin.oldfiles, { desc = 'Search Recent Files ("." for repeat)' })
            vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Search existing buffers" })
            vim.keymap.set('n', '<leader>fN', function()
                builtin.find_files { cwd = vim.fn.stdpath 'config' }
            end, { desc = "Search neovim files" })

            -- -- DAP
            -- vim.keymap.set('n', '<leader>fd', '', { desc = "DAP" })
            -- vim.keymap.set('n', '<leader>fdc', require 'telescope'.extensions.dap.commands, { desc = "Search commands" })
            -- vim.keymap.set('n', '<leader>fds', require 'telescope'.extensions.dap.configurations,
            --     { desc = "Search configurations" })
            -- vim.keymap.set('n', '<leader>fdb', require 'telescope'.extensions.dap.list_breakpoints,
            --     { desc = "Search breakpoints" })
            -- vim.keymap.set('n', '<leader>fdv', require 'telescope'.extensions.dap.variables,
            --     { desc = "Search variables" })
            -- vim.keymap.set('n', '<leader>fdf', require 'telescope'.extensions.dap.frames, { desc = "Search frames" })

            -- Slightly advanced example of overriding default behavior and theme
            -- vim.keymap.set('n', '<leader>/', function()
            --   -- You can pass additional configuratioN to Telescope to change the theme, layout, etc.
            --   builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
            --     winblend = 10,
            --     previewer = false,
            --   })
            -- end, { desc = "[/] Fuzzily search in current buffer" })

            -- It's also possible to pass additional configuration options.
            --  See `:help telescope.builtin.live_grep()` for information about particular keys
            -- vim.keymap.set('n', '<leader>f/', function()
            --   builtin.live_grep {
            --     grep_open_files = true,
            --     prompt_title = 'Live Grep in Open Files',
            --   }
            -- end, { desc = "Search in Open Files" })
        end,
    },
}
-- vim: ts=4 sts=4 sw=4 et

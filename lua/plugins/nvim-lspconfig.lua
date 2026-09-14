local setup_server = function(ls, opts)
    vim.lsp.config(ls, {
        -- Default options for all servers
        -- on_attach = function() end,

        -- root_dir = root_dir,

        capabilities = {
            textDocument = {
                foldingRange = {
                    dynamicRegistration = false,
                    lineFoldingOnly = true,
                },
            },
        },
    })
    vim.lsp.config(ls, opts)
    vim.lsp.inlay_hint.enable(true)
    vim.lsp.enable(ls)
end

return {
    "https://github.com/neovim/nvim-lspconfig",

    config = function()
        setup_server("bashls", {})
        setup_server("clangd", {})
        setup_server("cssls", {})
        setup_server("ctags-lsp", {
            -- cmd = { "ctags-lsp" },
            -- filetypes = { "lua" },
            -- root_dir = vim.uv.cwd(),
        })
        setup_server("glsl_analyzer", {})
        setup_server("html", {})
        setup_server("jsonls", {})
        setup_server("texlab", {})
        setup_server("lua_ls", {})
        setup_server("pyright", {})
        setup_server("ts_ls", {})
        setup_server("yamlls", {})
        setup_server("zls", {})

        -- Mappings
        -- See mappings 'gr*'
        vim.keymap.set('n', 'gr', '', { desc = "LSP" })

        vim.keymap.set('n', 'gh', ':LspClangdSwitchSourceHeader<CR>', { desc = "Switch header/source" })
        vim.keymap.set('n', 'gd', function()
            vim.lsp.buf.definition()
            vim.defer_fn(function()
                vim.cmd('normal! zt')
            end, 10)
        end, { desc = "Goto definition" })
        vim.keymap.set('n', 'gD', function()
            vim.lsp.buf.declaration()
            vim.defer_fn(function()
                vim.cmd('normal! zt')
            end, 10)
        end, { desc = "Goto declaration" })
        vim.keymap.set('n', 'gsd', ":vsplit | lua vim.lsp.buf.definition()<CR>", { desc = "Goto definition (split)" })

        vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, { desc = "Rename" })
        vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, { desc = "Signature help" })

        -- Diagnostic settings:
        -- see: `:help vim.diagnostic.config`
        -- Customizing how diagnostics are displayed
        vim.diagnostic.config({
            update_in_insert = true,
            severity_sort = true,

            float = {
                focusable = false,
                style = "minimal",
                border = "single",
                source = "if_many",
                header = "",
                prefix = "",
            },

            virtual_text = true,
        })

        -- See `:help vim.diagnostic.*` for documentation on any of the below functions
        -- local opts = { noremap = true, silent = true }
        vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1 }) end,
            { desc = "Next diagnostic" })
        vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1 }) end,
            { desc = "Previous diagnostic" })
        vim.keymap.set('n', 'grq', function() vim.diagnostic.setqflist() end,
            { desc = "List diagnostics in quickfix" })
        vim.keymap.set('n', 'grk',
            -- ":lua vim.diagnostic.open_float(nil, { focus = false })<CR>",
            function()
                local float = vim.diagnostic.config().float

                if float then
                    local config = type(float) == "table" and float or {}
                    config.scope = "line"

                    vim.diagnostic.open_float(config)
                end
            end,
            { desc = "Open diagnostic float" })

        -- Show line diagnostics automatically in hover window
        -- vim.cmd([[ autocmd! CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, { focus = false }) ]])
    end
}

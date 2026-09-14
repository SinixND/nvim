-- Format on save
vim.api.nvim_create_autocmd("BufWritePre", {
    buffer = buffer,
    callback = function()
        vim.lsp.buf.format { async = false }
    end
})

-- No continuing of comments (needed as autocommand!)
vim.api.nvim_create_autocmd('BufRead', {
    -- c
    -- Auto-wrap comments using 'textwidth', inserting the current comment
    -- 	leader automatically.
    --
    -- r
    -- Automatically insert the current comment leader after hitting
    -- 	<Enter> in Insert mode.
    --
    -- o
    -- Automatically insert the current comment leader after hitting 'o' or
    -- 	'O' in Normal mode.  In case comment is unwanted in a specific place
    -- 	use CTRL-U to quickly delete it. |i_CTRL-U|
    command = 'set formatoptions-=cro',
})

-- Use insert mode in terminal
vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
    pattern = { "*" },
    callback = function()
        if vim.opt.buftype:get() == "terminal" then
            vim.cmd(":startinsert")
        end
    end
})
-- vim.api.nvim_create_autocmd({ "TermClose", "BufLeave term://*" }, { command = "stopinsert" })

-- LaTeX
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
    end,
})

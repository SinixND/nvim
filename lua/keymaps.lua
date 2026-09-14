--------------------------------------
-- Define keymaps of Neovim and installed plugins.
---------------------------------------

-- local function map(mode, lhs, rhs)
--     vim.keymap.set(mode, lhs, rhs, { silent = true })
-- end

local function map(mode, lhs, rhs, opts)
    vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", {
        noremap = true,
        silent = true,
    }, opts or {}))
end

---------------------------------------
-- Neovim shortcuts
---------------------------------------
-- Inspect
map('n', 'gI', ':Inspect<CR>', { desc = "Inspect" })

-- Quit nvim and save session
map('n', '<leader>q', ':mks!<CR>:wqa<CR>', { desc = "Save session and quit" })

-- Write and format
map('n', '<C-s>', function()
    vim.cmd("w")
    vim.lsp.buf.format { async = true }
end)

-- -- Center cursor when moving 1/2 a screen
-- map('n', '<C-d>', '<C-d>zz')
-- map('n', '<C-u>', '<C-u>zz')

-- Set scroll amount of Ctrl+[U/D]
local fractionPage = .4;

map('n', '<C-d>', function()
    local scroll_amount = math.floor(vim.fn.winheight(0) * fractionPage)
    return scroll_amount .. '<C-d>zz'
end, { expr = true })

map('n', '<C-u>', function()
    local scroll_amount = math.floor(vim.fn.winheight(0) * fractionPage)
    return scroll_amount .. '<C-u>zz'
end, { expr = true })


-- Center cursor when searching
map('n', 'n', 'nzvzz')
map('n', 'N', 'Nzvzz')

-- Clear search highlighting
map('n', '<ESC>', ':nohl<CR>')

-- Folding
map('n', 'z<', 'zc', { desc = "[c] Close fold under cursor" })
map('n', 'z>', 'zo', { desc = "[o] Open fold under cursor" })
map('n', 'gz', '', { desc = "Global folds" })
map('n', 'gz<', 'zM', { desc = "[M] Close all folds" })
map('n', 'gz>', 'zR', { desc = "[R] Open all folds" })

-- Close buffer w/o closing split
map('n', '<C-q>', ':bp | bd #<CR>')

-- Focus split
-- map('n', '<C-h>', '<C-w>h', { desc = "Change to left split" })
map('n', '<C-j>', '<C-w>w', { desc = "Change to next split" })
map('n', '<C-k>', '<C-w>W', { desc = "Change to previous split" })
-- map('n', '<C-l>', '<C-w>l', { desc = "Change to right split" })

-- Resize with arrows
map('n', '<C-Up>', ':resize +2<CR>', { desc = "Resize split up by +2" })
map('n', '<C-Down>', ':resize -2<CR>', { desc = "Resize split down by -2" })
map('n', '<C-Left>', ':vertical resize -2<CR>', { desc = "Resize split left by -2" })
map('n', '<C-Right>', ':vertical resize +2<CR>', { desc = "Resize split right by +2" })

-- Tabs
map('n', '<leader>t', '', { desc = "Tabs" })
map('n', '<leader>tn', ':$tabnew<cr>', { desc = "New Empty" })
map('n', '<leader>tN', ':tabnew %<cr>', { desc = "New Tab" })
map('n', '<leader>tH', ':-tabmove<cr>', { desc = "Move Left" })
map('n', '<leader>tL', ':+tabmove<cr>', { desc = "Move Right" })
map('n', '<leader>th', ':tabprevious<cr>', { desc = "Previous tab" })
map('n', '<leader>tl', ':tabnext<cr>', { desc = "Next tab" })
map('n', '<leader>tq', ':tabclose<cr>', { desc = "Close current" })
map('n', '<leader>to', ':tabonly<cr>', { desc = "Close all other" })

-- Buffers
map('n', '<C-PageUp>', ':bp<CR>', { desc = "Previous buffer" })
map('n', '<C-PageDown>', ':bn<CR>', { desc = "Next buffer" })

-- Better indenting
map('x', '<', '<gv')
map('x', '>', '>gv')

map('n', '<leader>N', ':sp<CR> | :e ~/.config/nvim/init.lua<CR>', { desc = "Open nvim config" })

-- Multiline edit
-- map('x', 'I', ':s/^\\s*// | nohl' .. ('<left>'):rep(8))
-- map('x', 'I', ":normal I")

-- map('x', 'A', ':s/$// | nohl' .. ('<left>'):rep(8))
-- map('x', 'A', ":normal A")

-- Send grep to quickfix
map('n', '<leader>/', ":cope<CR>:wincmd p<CR>:vimgrep  %" .. ('<left>'):rep(2), { desc = "Grep to quickfix" })

-- Toggle line wrap
map('n', '<A-z>', ':set wrap!<CR>')

---------------------------------------
-- Quickfix
---------------------------------------
map('n', ']q', ':cnext<CR>', { desc = "Next quickfix" })
map('n', '[q', ':cprev<CR>', { desc = "Previous quickfix" })

---------------------------------------
-- Locationlist
---------------------------------------
map('n', ']l', ':lnext<CR>', { desc = "Next quickfix" })
map('n', '[l', ':lprev<CR>', { desc = "Previous quickfix" })

---------------------------------------
-- Personal
---------------------------------------
-- GNU Make keymaps
vim.keymap.set('n', '<leader>m', ':make ', { desc = "make ..." })

-- Accept but dont execute in cmdline
vim.keymap.set('c', '<CR>', function()
    if vim.fn.pumvisible() == 1 then
        return '<C-y>'
    end
    return '<CR>'
end, { expr = true })

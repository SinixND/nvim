-- Ask for confirmation for unsaved changes
vim.g.confirm = true
-- formatoptions are set in autocommands.lua
vim.g.autoformat = true
---------------------------------------
-- Behaviour
---------------------------------------
-- Search
vim.opt.path:append { "**" }
vim.opt.ignorecase = true
vim.opt.smartcase = true
-- Preview replace
vim.opt.inccommand = 'split'
-- Enable mouse support
vim.opt.mouse = 'a'
-- Copy/paste to system clipboard
vim.opt.clipboard = 'unnamedplus'
-- Save undo history
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
-- Autocomplete options
vim.opt.completeopt = 'menuone,preview,fuzzy,noselect' --noinsert,noselect,
-- Decrease update time
vim.opt.updatetime = 250
-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
-- o.timeoutlen = 300
-- Minimal number of screen lines to keep around the cursor.
vim.opt.scrolloff = 2
-- vim.opt.sidescroll = 5
-- vim.opt.sidescrolloff = 5
-- Wrapping
vim.opt.wrap = true
vim.opt.linebreak = true
-- Window title
vim.opt.title = true
-- Enhanced command-line completion
vim.opt.wildmenu = true
-- Splits
vim.opt.splitright = true
vim.opt.splitbelow = true
-- Folding
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldmethod = "indent"
-- vim.opt.foldmethod = "expr"
-- vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
---------------------------------------
-- UI
---------------------------------------
-- Show line number
vim.opt.number = true
vim.opt.relativenumber = false
-- Highlight matching parenthesis
vim.opt.showmatch = true
-- Show command in last line of screen
vim.opt.showcmd = true
-- Line lenght marker at 40 columns
vim.opt.colorcolumn = "40,80"
-- Enable 24-bit RGB colors
vim.opt.termguicolors = true
-- Set global statusline
vim.opt.laststatus = 3
-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false
-- Keep signcolumn on by default opt.signcolumn = 'yes'
vim.opt.signcolumn = 'yes'
-- Show cursor position (row/col)
vim.opt.ruler = true
-- Show which line your cursor is on
vim.opt.cursorline = true
-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = {
    tab = '» ',
    lead = ' ',
    multispace = '·',
    trail = '·',
    extends = '»',
    precedes = '«',
    nbsp = '␣'
}
vim.opt.showbreak = "> "
vim.opt.winborder = "rounded"
---------------------------------------
-- Tabs, indent
---------------------------------------
-- Spaces per tabchar
vim.opt.tabstop = 4
-- Indentation step width; 0 = tabstop
vim.opt.shiftwidth = 0
-- <Tab> width while editing; 0 = off, negative = shiftwidth
vim.opt.softtabstop = -1
-- Use spaces instead of tabs: true
vim.opt.expandtab = true
-- Autoindent new lines
-- o.autoindent = true
-- o.smartindent = true
---------------------------------------
-- Performance: Memory, CPU
---------------------------------------
-- Enable background buffers
vim.opt.hidden = true
-- Remember N lines in history
vim.opt.history = 1000
-- Faster scrolling
vim.opt.lazyredraw = true
-- Max column for syntax highlight
-- o.synmaxcol = 240
-- ms to wait for trigger an event
vim.opt.updatetime = 150
---------------------------------------
-- Filetypes
---------------------------------------
vim.filetype.add {
    extension = {
        vs = 'glsl',
        fs = 'glsl',
        h = 'c',
    },
}

---------------------------------------
-- Spellchecking
---------------------------------------
vim.opt.spelllang = {
    'de',
    'de_de',
    'en_us',
}
---------------------------------------
-- Startup
---------------------------------------
-- Disable builtin plugins
local disabled_built_ins = {
    "2html_plugin",
    "getscript",
    "getscriptPlugin",
    "gzip",
    "logipat",
    -- "netrw",
    "netrwPlugin",
    "netrwSettings",
    "netrwFileHandlers",
    "matchit",
    "tar",
    "tarPlugin",
    "rrhelper",
    "spellfile_plugin",
    "vimball",
    "vimballPlugin",
    "zip",
    "zipPlugin",
    "tutor",
    "rplugin",
    "synmenu",
    "optwin",
    "compiler",
    "bugreport",
    "ftplugin",
}
for _, plugin in pairs(disabled_built_ins) do
    vim.g["loaded_" .. plugin] = 1
end

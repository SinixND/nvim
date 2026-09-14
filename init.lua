-- Set leader before loading Lazy
vim.g.mapleader = ' '

-- Load plugins
require("/lazy")

-- Import Lua modules
require("/options")
require("/keymaps")
require("/autocommands")
require("/termdebug")

-- Set coljrscheme
vim.cmd [[colorscheme nordice]]

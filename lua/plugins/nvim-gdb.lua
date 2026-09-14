return {
    "https://github.com/sakhnik/nvim-gdb",
    lazy = false,
    init = function()
        vim.g.nvimgdb_disable_start_keymaps = 1
    end,
    config = function()
        vim.g.nvimgdb_config = {
            set_tkeymaps = 0,
            set_focus = 1,
        }
    end,
    keys = {
        { "<F5>",       ":GdbStart gdb -q",         desc = "GDB Start" },
        { "<leader>dd", ":GdbStart gdb -q",         desc = "GDB Start" },

        { "<F6>",       ":GdbContinue<CR>",         desc = "GDB Continue" },
        { "<leader>dc", ":GdbContinue<CR>",         desc = "GDB Continue" },

        { "<F9>",       ":GdbBreakpointToggle<CR>", desc = "Toggle Breakpoint" },
        { "<leader>db", ":GdbBreakpointToggle<CR>", desc = "Toggle Breakpoint" },

        { "<F10>",      ":GdbNext<CR>",             desc = "Step Over" },
        { "<leader>dn", ":GdbNext<CR>",             desc = "Step Over" },

        { "<F11>",      ":GdbStep<CR>",             desc = "Step Into" },
        { "<leader>di", ":GdbStep<CR>",             desc = "Step Into" },

        { "<F12>",      ":GdbFinish<CR>",           desc = "Step Out" },
        { "<leader>do", ":GdbFinish<CR>",           desc = "Step Out" },

        { "<leader>dl", ":GdbStart lldb",           desc = "LLDB start" },

    },
}

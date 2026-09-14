vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end

vim.g.colors_name = "nordice"
vim.o.termguicolors = true

--      Nord      Iceberg   Tokyo(and other)
-- 0:  "#2e3440" '#1e2132' "#1a1b26"
-- 1:  "#3b4252" '#e27878' "#15161e"
-- 2:  "#434c5e" '#b4be82' "#3b4261"
-- 3:  "#4c566a" '#e2a478' "#565f89"
-- 4:  "#d8dee9" '#84a0c6' "#"
-- 5:  "#e5e9f0" '#a093c7' "#"
-- 6:  "#eceff4" '#89b8c2' "#59c2d7"
-- 7:  "#8fbcbb" '#c6c8d1' "#73daca"
-- 8:  "#88c0d0" '#6b7089' "#2ac3de"
-- 9:  "#81a1c1" '#e98989' "#7dcfff"
-- 10: "#5e81ac" '#c0ca8e' "#7aa2f7"
-- 11: "#bf616a" '#e9b189' "#db4b4b"
-- 12: "#d08770" '#91acd1' "#ff9e64"
-- 13: "#ebcb8b" '#ada0d3' "#e0af68"
-- 14: "#a3be8c" '#95c4ce' "#9ece6a"
-- 15: "#b48ead" '#d2d4de' "#9d7cd8"

-- Truecolor GUI palette
local c = {
    bg_0      = "#131421",
    bg_1      = "#151623",
    bg_2      = "#3b4261",
    inactive  = "#4c566a",
    fg_0      = "#d8dee9",
    fg_1      = "#e5e9f0",
    fg_2      = "#eceff4",
    greenblue = "#8fccbb",
    bluegreen = "#88c0e0",
    gray      = "#81a1c1",
    blue      = "#5e91bc",
    red       = "#d27878",
    orange    = "#e29468",
    yellow    = "#ebcb8b",
    green     = "#a3be8c",
    purple    = "#b48ead",
}

-- Terminal color mapping
local c_term = {
    ni_0_term  = 0,
    ni_1_term  = 8,
    ni_2_term  = nil,
    ni_3_term  = 8,
    ni_4_term  = nil,
    ni_5_term  = 7,
    ni_6_term  = 15,
    ni_7_term  = 14,
    ni_8_term  = 6,
    ni_9_term  = 4,
    ni_10_term = 12,
    ni_11_term = 1,
    ni_12_term = 11,
    ni_13_term = 3,
    ni_14_term = 2,
    ni_15_term = 5,
}

-- All highlight groups in a single table, alphabetically sorted **within sections**
local groups = {
    Normal                     = { fg = c.fg_1, bg = c.bg_1 },
    -- Core Syntax
    Boolean                    = { fg = c.orange },
    Character                  = { fg = c.green },
    Comment                    = { fg = c.inactive },
    Conditional                = { fg = c.blue },
    Constant                   = { fg = c.orange },
    Directory                  = { fg = c.blue },
    Function                   = { fg = c.blue },
    Identifier                 = { fg = c.bluegreen },
    Keyword                    = { fg = c.greenblue },
    Label                      = { fg = c.blue },
    Number                     = { fg = c.orange },
    Operator                   = { fg = c.gray },
    PreProc                    = { fg = c.gray },
    Repeat                     = { fg = c.blue },
    Statement                  = { fg = c.blue },
    String                     = { fg = c.green },
    Structure                  = { fg = c.bluegreen },
    Special                    = { fg = c.bluegreen },
    SpecialChar                = { fg = c.gray },
    Type                       = { fg = c.bluegreen },

    -- Editor UI
    Added                      = { fg = c.green },
    ColorColumn                = { bg = c.bg_1 },
    CursorLine                 = { bg = c.bg_1 },
    CursorLineNr               = { fg = c.yellow, bold = true },
    FloatBorder                = { fg = c.bg_2 },
    IncSearch                  = { fg = c.bg_1, bg = c.yellow },
    LineNr                     = { fg = c.bg_2 },
    LspInlayHint               = { fg = c.inactive, bg = c.bg_1 },
    MatchParen                 = { fg = c.orange },
    NormalFloat                = { fg = c.fg_1, bg = c.bg_1 },
    NormalNC                   = { fg = c.fg_1, bg = c.bg_0 },
    Pmenu                      = { fg = c.fg_1, bg = c.bg_1 },
    PmenuSbar                  = { fg = c.fg_1, bg = c.bg_1 },
    PmenuSel                   = { fg = c.bg_2, bg = c.gray },
    PmenuThumb                 = { fg = c.inactive, bg = c.bg_2 },
    Removed                    = { fg = c.red },
    Search                     = { fg = c.bg_2, bg = c.yellow },
    SignColumn                 = { fg = c.fg_1, bg = c.bg_1 },
    StatusLine                 = { fg = c.fg_1, bg = c.bg_1 },
    StatusLineNC               = { fg = c.inactive, bg = c.bg_2 },
    Title                      = { fg = c.blue },
    VertSplit                  = { fg = c.bg_2, bg = c.bg_1 },
    Visual                     = { bg = c.bg_2 },
    WinSeparator               = { fg = c.bg_2 },

    -- Diagnostics
    DiagnosticError            = { fg = c.red },
    DiagnosticHint             = { fg = c.greenblue },
    DiagnosticInfo             = { fg = c.bluegreen },
    DiagnosticWarn             = { fg = c.yellow },

    -- Treesitter
    ["@boolean"]               = { link = "Boolean" },
    ["@comment"]               = { link = "Comment" },
    ["@conditional"]           = { link = "Conditional" },
    ["@constant"]              = { link = "Constant" },
    ["@function"]              = { link = "Function" },
    ["@keyword"]               = { link = "Keyword" },
    ["@keyword.modifier"]      = { fg = c.purple },
    ["@number"]                = { link = "Number" },
    ["@operator"]              = { link = "Operator" },
    ["@parameter"]             = { fg = c.fg_2 },
    ["@property"]              = { fg = c.greenblue },
    ["@punctuation.delimiter"] = { fg = c.gray },
    ["@repeat"]                = { link = "Repeat" },
    ["@type"]                  = { link = "Type" },
    ["@variable.parameter"]    = { link = "@parameter" },

    -- Telescope
    TelescopeBorder            = { fg = c.gray },

    -- LSP
    ["@lsp.type.enumMember"]   = { fg = c.yellow },
    ["@lsp.type.macro"]        = { fg = c.purple },
    ["@lsp.mod.readonly"]      = { fg = c.yellow },
}

-- Apply highlights
for group, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, group, opts)
end

-- Set Neovim terminal colors
for i = 0, 15 do
    local key = "ni_" .. i .. "_term"
    if c_term[key] then
        vim.g["terminal_color_" .. i] = c["ni_" .. i]
    end
end

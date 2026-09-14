-- https://github.com/L3MON4D3/LuaSnip/blob/master/Examples/snippets.lua
return {
    "L3MON4D3/LuaSnip",

    config = function()
        require("luasnip.loaders.from_vscode").load_standalone({
            path = "~/.config/Code/User/snippets/custom_snippets.code-snippets"
        })

        require("luasnip.loaders.from_vscode").lazy_load({
            paths = {
                "./snippets"
            }
        })
    end,
}

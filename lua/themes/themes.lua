return {
    { "projekt0n/github-nvim-theme", name = "github-theme" },
    "tanvirtin/monokai.nvim",
    "ellisonleao/gruvbox.nvim",
    "p00f/alabaster.nvim",
    "Mofiqul/dracula.nvim",
    "olimorris/onedarkpro.nvim",
    {
        "shatur/neovim-ayu",
        config = function()
            local colors = require("ayu.colors")
            colors.generate(true)

            require("ayu").setup({
                overrides = {
                    Normal = { bg = "None" },
                    NormalFloat = { bg = "None" },
                    ColorColumn = { bg = "None" },
                    Folded = { bg = "None" },
                    VertSplit = { bg = "None" },
                    LineNr = { bg = colors.bg, fg = "#808080" },
                    CursorLineNr = { bg = colors.bg },
                    SignColumn = { bg = colors.bg },
                },
            })
        end,
    },
    {
        "Mofiqul/adwaita.nvim",
        lazy = false,
        priority = 1000,
    },
    {
        "d-bastian/gruber-dark.nvim",
        name = "gruber-dark",
        lazy = false,
        priority = 1000,
        config = function()
            require("gruber-dark").setup({
                transparent = true,
                terminal_colors = true,
            })
        end,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        opts = {
            transparent_background = true,
            float = {
                transparent = true,
            },
        },
    },
}

return {
    -- Main Plugins
    "tpope/vim-fugitive",
    {
        "dlyongemallo/diffview-plus.nvim",
        version = "*",
    },
    "lewis6991/gitsigns.nvim",
    {
        "saghen/blink.indent",
        --- @module 'blink.indent'
        --- @type blink.indent.Config
        opts = {
            static = {
                enabled = true,
                char = "│",
            },
            scope = {
                enabled = true,
                char = "┃",
            },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
    },

    -- Mini.nvim plugins

    { "nvim-mini/mini.pairs", version = "*" },
    { "nvim-mini/mini.comment", version = "*" },
    { "nvim-mini/mini.surround", version = "*" },
    { "nvim-mini/mini.statusline", version = "*" },
    { "nvim-mini/mini.tabline", version = "*" },

    -- Formatting
    {
        "stevearc/conform.nvim",
        opts = {},
    },

    -- Editor
    {
        "MagicDuck/grug-far.nvim",
        config = function()
            require("grug-far").setup()
        end,
    },

    -- Completion
    {
        "saghen/blink.cmp",
        dependencies = {
            "saghen/blink.lib",
            "rafamadriz/friendly-snippets",
        },
        build = function()
            require("blink.cmp").build():pwait()
        end,

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            keymap = {
                preset = "default",
                ["<C-g>"] = { "show", "show_documentation", "hide_documentation" },
            },
            completion = { documentation = { auto_show = false } },
            sources = { default = { "lsp", "path", "snippets", "buffer" } },
            fuzzy = { implementation = "prefer_rust_with_warning" },
        },
    },

    -- Mason / LSP
    {
        "mason-org/mason-lspconfig.nvim",
        lazy = false,

        opts = {
            ensure_installed = {
                "bashls",
                "docker_compose_language_service",
                "gopls",
                "rust_analyzer",
                "helm_ls",
                "jsonls",
                "lua_ls",
                "pylsp",
                "roslyn_ls",
                "tombi",
                "ts_ls",
                "yamlls",
            },
        },

        dependencies = {
            {
                "mason-org/mason.nvim",
                lazy = false,
                opts = {},
            },

            {
                "neovim/nvim-lspconfig",
                lazy = false,
            },
        },
    },

    -- Telescope
    {
        "nvim-telescope/telescope.nvim",
        version = "*",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
    },

    -- File browser
    {
        "stevearc/oil.nvim",
        ---@module 'oil'
        ---@type oil.SetupOpts
        opts = {},
        -- Optional dependencies
        dependencies = { { "nvim-mini/mini.icons", opts = {} } },
        lazy = false,
    },
}

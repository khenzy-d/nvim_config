-- Netrw Disabling (Best practice)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Settings
require("config.lazy")
require("config.settings")
require("config.keybinds")

-- Plugins customizations
require("customize.mason-setup")
require("customize.oil-setup")
require("customize.mini-setup")
require("customize.conform-setup")
require("customize.telescope-setup")
require("customize.diffview-setup")

-- Treesitter languages
require("nvim-treesitter").install({
    "lua",
    "css",
    "html",
    "javascript",
    "typescript",
    "c_sharp",
    "c",
    "go",
    "sql",
    "yaml",
    "json",
    "helm",
    "python",
    "powershell",
})

--Enable
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "<filetype>" },
    callback = function()
        vim.treesitter.start()
    end,
})

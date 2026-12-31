require("conform").setup({
    formatters_by_ft = {
        ["_"] = { "trim_whitespace", "trim_newlines" },
        lua = { "stylua" },
        nginx = { "nginxfmt" },
        markdown = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        ["yaml.helm-values"] = { "prettier" },
        helm = {},
        html = { "prettier" },
        xml = { "xmlformatter" },
        xaml = { "xmlformatter" },
        css = { "prettier" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        python = { "black" },
        go = { "gofmt" },
        rust = { "rustfmt", lsp_format = "fallback" },
        sh = { "shfmt" },
        toml = { "tombi" },
    },
    formatters = {
        nginxfmt = {
            append_args = { "-i", "4", "--max-empty-lines", "1" },
        },
        stylua = {
            prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
        },
        xmlformatter = {
            prepend_args = { "--selfclose", "--selfclose-space" },
            args = { "--indent", "4", "--indent-char", " ", "--blanks", "-" },
        },
    },
})

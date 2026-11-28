-- code formatter

vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
    format_after_save = {},
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_format", "ruff_organize_imports" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        sh = { "beautysh" },
        zsh = { "beautysh" },
        svelte = { "oxfmt" },
        html = { "oxfmt" },
        css = { "oxfmt" },
        javascript = { "oxfmt" },
        typescript = { "oxfmt" },
        zig = { "zigfmt" },
        go = { "gofmt" },
        bib = { "bibtex-tidy" },
        tex = { "tex-fmt" },
        json = { "jq" },
        jsonc = { "oxfmt" },
        rust = { "rustfmt" },
        elixir = { "mix" },
        gleam = { "gleam" },
        glsl = { "glsl_analyzer" },
        cmake = { "cmake_format" },
        java = { "clang-format" },
        typst = { "typstyle" },
        vue = { "oxfmt" },
        odin = { "odinfmt" },
        qml = { "qmlformat" },
        ocaml = { "ocamlformat" },
    },
    formatters = {
        stylua = {
            prepend_args = { "--indent-type", "Spaces" },
        },
        ["tex-fmt"] = {
            prepend_args = { "-n" },
        },
        glsl_analyzer = {
            command = "glsl_analyzer",
            args = { "--format", "$FILENAME" },
        },
    },
})

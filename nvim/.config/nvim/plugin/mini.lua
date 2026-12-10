-- mini.nvim packages setup

vim.pack.add({ "https://github.com/nvim-mini/mini.icons" })
vim.pack.add({ "https://github.com/nvim-mini/mini.comment" })

require("mini.icons").setup()
require("mini.comment").setup({
    mappings = {
        comment = "<C-_>",
        comment_line = "<C-_>",
        comment_visual = "<C-_>",
    },
})

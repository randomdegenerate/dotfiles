vim.pack.add({
    -- { src = "https://github.com/tribela/transparent.nvim"},
    { src = "https://github.com/stevearc/oil.nvim"},
    { src = "https://github.com/nvim-mini/mini.pick"},
    { src = "https://github.com/catppuccin/nvim"},
    { src = "https://github.com/lervag/vimtex"},
})

require("oil").setup()
require("mini.pick").setup()

vim.g.vimtex_view_method = "zathura"

vim.cmd.colorscheme "catppuccin-mocha"



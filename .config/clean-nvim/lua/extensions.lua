
vim.pack.add({
    -- { src = "https://github.com/tribela/transparent.nvim"},
    { src = "https://github.com/nvim-mini/mini.pick"},
   { src = "https://github.com/catppuccin/nvim"},
    { src = "https://github.com/lervag/vimtex"},

    -- file explorer plugin(oil or [tree])
    { src = 'https://github.com/nvim-tree/nvim-tree.lua',},
    { src = 'https://github.com/nvim-tree/nvim-web-devicons'},
})


require("mini.pick").setup()

vim.g.vimtex_view_method = "zathura"

vim.cmd.colorscheme "catppuccin-mocha"

--@type nvim_tree.config
local nv_t_config = {
    sort = {
      sorter = "case_sensitive",
    },
    view = {
      width = 25,
    },
    renderer = {
      group_empty = true,
    },
    filters = {
      dotfiles = true,
    },
} 


require('nvim-tree').setup(nv_t_config)




require("config")
require("lsp")
require("extensions")

-- Basic keymaps to live
vim.g.mapleader = " "
vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>w', ':write<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')
vim.keymap.set('n', '<leader>e', ':e .<CR>')
vim.keymap.set('n', '<leader>f', ':Pick files<CR>')






